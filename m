From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Thu, 10 Dec 2026 21:32:32 +0000
Message-ID: <599227.r6288672479@nixpkgs.nixlore.dev>
In-Reply-To: <599227@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#pullrequestreview-6288672479
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210213232.fVmdN8aAFLypCDG0C5TOGYfI_2MCJcERiw0ydMYsYkc@z>

Changes requested.

I have some questions and some suggestions. My main question is: why package the prereleases? I am not familiar with the package, so I do wonder if upstream deliberately does not mark them as alpha/beta.

Another question is: why not use nixpkgs dependencies? I gave this package a try once before, but I parked that because I was not 100% satisfied with the builder changes, plus I'd probably want to package the dependency versions we don't have yet (odb 2.6, quill 10) instead of overriding them.

But I tried using nixpkgs dependencies, the diff is below so you can take a look and check if you think it is worth it trying that approach. I used the stable release so some things need adjustments, let me know if you would like some help to go that way instead of vendoring everything. The OpenSSL 3.3.1 from 2024 is one of my biggest concerns, that series is no longer supported and the launcher downloads over HTTPS with it.

Diff: build against nixpkgs' libraries (1.1.8)
`dependencies.nix` is removed.
```diff
diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
index 6bdf7521cd10..2933fde8a884 100644
--- a/pkgs/by-name/iw/iw4x-launcher/package.nix
+++ b/pkgs/by-name/iw/iw4x-launcher/package.nix
@@ -1,90 +1,148 @@
 {
   lib,
-  fetchFromGitHub,
   stdenv,
-  build2,
-  bpkg,
+  fetchFromGitHub,
   fetchurl,
+  boost,
+  build2,
+  ftxui,
+  libblake3,
+  libodb,
+  libodb-sqlite,
+  makeBinaryWrapper,
+  miniz,
+  nix-update-script,
+  openssl,
+  quill-log,
+  steam,
+  versionCheckHook,
+  writeShellScript,
 }:
 
 let
-  bpkgArchives = import ./dependencies.nix { inherit lib fetchurl; };
+  # The pregenerated database code only works with ODB 2.6, bpkg and bdep still need 2.5
+  libodb_2_6 = libodb.overrideAttrs (
+    finalAttrs: _: {
+      version = "2.6.0";
+      src = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/odb/libodb-${finalAttrs.version}.tar.gz";
+        hash = "sha256-2+v3LVCzvCO22vt7JEIlLZ939Lq1Tic91JIgeASOfBo=";
+      };
+    }
+  );
+  libodb-sqlite_2_6 = (libodb-sqlite.override { libodb = libodb_2_6; }).overrideAttrs (
+    finalAttrs: _: {
+      version = "2.6.0";
+      src = fetchurl {
+        url = "https://pkg.cppget.org/1/stable/odb/libodb-sqlite-${finalAttrs.version}.tar.gz";
+        hash = "sha256-0VPZ8KTXhqktH/gLQ3OHqmhvSpnqo+eZoYfnK600CF4=";
+      };
+    }
+  );
+  # Does not build with newer versions
+  quill-log_10 = quill-log.overrideAttrs (
+    finalAttrs: _: {
+      version = "10.1.0";
+      src = fetchFromGitHub {
+        owner = "odygrd";
+        repo = "quill";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-nCU+7y2ssvV8VDxQ51fjG4d/vsmWRkHpWWoUaXNTQcQ=";
+      };
+    }
+  );
+
+  # Proton and the Companion helper from the game files need a FHS environment
+  fhsEnv = steam.buildRuntimeEnv {
+    name = "iw4x-launcher-env";
+    runScript = writeShellScript "iw4x-launcher-env" ''
+      exec "$@"
+    '';
+    # Used by Wine, Proton does not run in the Steam Linux Runtime here
+    extraLibraries = pkgs: [
+      pkgs.SDL2
+      pkgs.libgcrypt
+      pkgs.libxcomposite
+      pkgs.libxxf86vm
+    ];
+    # The launcher exits after starting the game
+    dieWithParent = false;
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "iw4x-launcher";
-  version = "1.1.9-a.4";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "iw4x";
     repo = "launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b8NCUZ/In5RuIKFLElEoW30118EA/0D8JUoiLtNaJuM=";
+    hash = "sha256-uXYiS0+ZquVxlF53EGDvVQl8EK92q+DHKnQ9X1fAtNw=";
   };
 
-  strictDeps = true;
+  sourceRoot = "${finalAttrs.src.name}/launcher";
 
-  # At the moment there is a hard requirement for the executable to be in the game directory, which breaks with the nix store.
-  # Until this has changed upstream, patch out that requirement.
   postPatch = ''
-    substituteInPlace launcher/launcher/launcher.cxx \
-      --replace-fail 'path d (self_path ().parent_path ());' \
-                     'path d (current_path ());'
+    # Header-only libraries have nothing to link against
+    sed -i -E '/^import .*%lib\{(boost_asio|boost_beast|quill)\}/d' launcher/buildfile
+    substituteInPlace launcher/buildfile \
+      --replace-fail 'libboost-system%lib{boost_system}' 'libboost-filesystem%lib{boost_filesystem}'
+
+    # Do not bind to old glibc symbol versions
+    substituteInPlace launcher/buildfile \
+      --replace-fail "glibc = (\$tsys == 'linux-gnu' && \$tcpu == 'x86_64')" 'glibc = false'
+
+    # The game is in the working directory, not next to the launcher
+    substituteInPlace launcher/launcher.cxx \
+      --replace-fail '  reanchor_cwd ();' "" \
+      --replace-fail 'launcher must be in Modern Warfare 2 directory, ' 'launcher must be run from the Modern Warfare 2 directory, ' \
+      --replace-fail 'next to iw4mp.exe' 'which contains iw4mp.exe'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     build2
-    bpkg
+    makeBinaryWrapper
   ];
 
-  configurePhase = ''
-    runHook preConfigure
-
-    bpkg create -d build-dir cc config.cxx="$CXX" config.install.root="$out"
-
-    runHook postConfigure
-  '';
-
-  buildPhase =
-    let
-      archivePath = archive: "bpkg-packages/${archive.name}";
-      stageArchive =
-        archive: "ln -s ${lib.escapeShellArg archive.path} ${lib.escapeShellArg (archivePath archive)}";
-      # The '?' prefix tells bpkg to build a package only if it is needed.
-      packageArgument =
-        archive: (lib.optionalString (archive.dependency or false) "?") + archivePath archive;
-    in
-    ''
-      runHook preBuild
-
-      # bpkg expects the original archive names, not the hash-prefixed Nix paths.
-      mkdir -p bpkg-packages
-      ${lib.concatMapStringsSep "\n" stageArchive bpkgArchives}
-
-      # Give the dependencies as inputs.
-      bpkg build --yes -d build-dir \
-        ${lib.escapeShellArgs (map packageArgument bpkgArchives)} \
-        launcher/
-
-      runHook postBuild
-    '';
-
-  doCheck = true;
+  buildInputs = [
+    boost
+    ftxui
+    libblake3
+    libodb_2_6
+    libodb-sqlite_2_6
+    miniz
+    openssl
+    quill-log_10
+  ];
 
-  checkPhase = ''
-    runHook preCheck
+  shareDocName = "iw4x-launcher";
 
-    bpkg test -d build-dir launcher
+  build2ConfigureFlags = [
+    "config.cc.libs+=-lsqlite3"
+  ];
 
-    runHook postCheck
+  postInstall = ''
+    mkdir -p $out/libexec
+    mv $out/bin/iw4x-launcher $out/libexec/iw4x-launcher
+    makeWrapper ${lib.getExe fhsEnv} $out/bin/iw4x-launcher \
+      --add-flags "$out/libexec/iw4x-launcher --no-self-update --no-shortcuts"
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    bpkg install -d build-dir launcher config.install.root="$out"
-
-    runHook postInstall
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  # The wrapper cannot run in the sandbox
+  versionCheckProgram = "${placeholder "out"}/libexec/iw4x-launcher";
+
+  passthru.updateScript = nix-update-script {
+    # Skip the alpha and beta releases, they are not marked as prereleases
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=^v([0-9.]+)$"
+    ];
+  };
 
   meta = {
     description = "Official launcher for the IW4x mod";
@@ -92,10 +150,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://iw4x.io";
     downloadPage = "https://github.com/iw4x/launcher";
     changelog = "https://github.com/iw4x/launcher/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ andrewfield ];
     mainProgram = "iw4x-launcher";
-    platforms = lib.platforms.linux;
-    broken = stdenv.hostPlatform.isDarwin;
+    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
```
