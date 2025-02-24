From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] texpresso: move to pkgs/by-name
Date: Mon, 24 Feb 2025 08:57:09 +0000
Message-ID: <384706.patch.4a3755155c5d@nixpkgs.nixlore.dev>
In-Reply-To: <384706@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706/commits/4a3755155c5ddb1faa027c16504c3c0ff02535ba
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texpresso/package.nix         | 88 +++++++++++++++++++
 pkgs/by-name/te/texpresso/tectonic.nix        | 42 +++++++++
 .../typesetting/tex/texpresso/default.nix     | 88 -------------------
 .../typesetting/tex/texpresso/tectonic.nix    | 42 ---------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 130 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/te/texpresso/package.nix
 create mode 100644 pkgs/by-name/te/texpresso/tectonic.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texpresso/default.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texpresso/tectonic.nix

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
new file mode 100644
index 000000000000..eae765f8e1c1
--- /dev/null
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -0,0 +1,88 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  writeScript,
+  mupdf,
+  SDL2,
+  re2c,
+  freetype,
+  jbig2dec,
+  harfbuzz,
+  openjpeg,
+  gumbo,
+  libjpeg,
+  callPackage,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "texpresso";
+  version = "0-unstable-2025-01-29";
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "CC=gcc" "CC=${stdenv.cc.targetPrefix}cc" \
+      --replace-fail "LDCC=g++" "LDCC=${stdenv.cc.targetPrefix}c++"
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+    mupdf
+    SDL2
+    re2c
+    freetype
+    jbig2dec
+    harfbuzz
+    openjpeg
+    gumbo
+    libjpeg
+  ];
+
+  src = fetchFromGitHub {
+    owner = "let-def";
+    repo = "texpresso";
+    rev = "c42a5912f501f180984840fa8adf9ffc09c5ac13";
+    hash = "sha256-T/vou7OcGtNoodCrznmjBLxg6ZAFDCjhpYgNyZaf44g=";
+  };
+
+  buildFlags = [ "texpresso" ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Wno-error=implicit-function-declaration"
+    ]
+  );
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 -t "$out/bin/" "build/${pname}"
+    runHook postInstall
+  '';
+
+  # needs to have texpresso-tonic on its path
+  postInstall = ''
+    wrapProgram $out/bin/texpresso \
+      --prefix PATH : ${lib.makeBinPath [ passthru.tectonic ]}
+  '';
+
+  passthru = {
+    tectonic = callPackage ./tectonic.nix { };
+    updateScript = writeScript "update-texpresso" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl jq nix-update
+
+      tectonic_version="$(curl -s "https://api.github.com/repos/let-def/texpresso/contents/tectonic" | jq -r '.sha')"
+      nix-update --version=branch texpresso
+      nix-update --version=branch=$tectonic_version texpresso.tectonic
+    '';
+  };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Live rendering and error reporting for LaTeX";
+    maintainers = with lib.maintainers; [ nickhu ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/te/texpresso/tectonic.nix b/pkgs/by-name/te/texpresso/tectonic.nix
new file mode 100644
index 000000000000..515fc53cf3cb
--- /dev/null
+++ b/pkgs/by-name/te/texpresso/tectonic.nix
@@ -0,0 +1,42 @@
+{
+  tectonic-unwrapped,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+tectonic-unwrapped.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    pname = "texpresso-tonic";
+    version = "0.15.0-unstable-2024-04-19";
+    src = fetchFromGitHub {
+      owner = "let-def";
+      repo = "tectonic";
+      rev = "b38cb3b2529bba947d520ac29fbb7873409bd270";
+      hash = "sha256-ap7fEPHsASAphIQkjcvk1CC7egTdxaUh7IpSS5os4W8=";
+      fetchSubmodules = true;
+    };
+    useFetchCargoVendor = true;
+    cargoHash = "sha256-mqhbIv5r/5EDRDfP2BymXv9se2NCKxzRGqNqwqbD9A0=";
+    # rebuild cargoDeps by hand because `.overrideAttrs cargoHash`
+    # does not reconstruct cargoDeps (a known limitation):
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) src;
+      name = "${finalAttrs.pname}-${finalAttrs.version}";
+      hash = finalAttrs.cargoHash;
+      patches = finalAttrs.cargoPatches;
+    };
+    # binary has a different name, bundled tests won't work
+    doCheck = false;
+    postInstall = ''
+      ${prevAttrs.postInstall or ""}
+
+      # Remove the broken `nextonic` symlink
+      # It points to `tectonic`, which doesn't exist because the exe is
+      # renamed to texpresso-tonic
+      rm $out/bin/nextonic
+    '';
+    meta = prevAttrs.meta // {
+      mainProgram = "texpresso-tonic";
+    };
+  }
+)
diff --git a/pkgs/tools/typesetting/tex/texpresso/default.nix b/pkgs/tools/typesetting/tex/texpresso/default.nix
deleted file mode 100644
index eae765f8e1c1..000000000000
--- a/pkgs/tools/typesetting/tex/texpresso/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  writeScript,
-  mupdf,
-  SDL2,
-  re2c,
-  freetype,
-  jbig2dec,
-  harfbuzz,
-  openjpeg,
-  gumbo,
-  libjpeg,
-  callPackage,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "texpresso";
-  version = "0-unstable-2025-01-29";
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "CC=gcc" "CC=${stdenv.cc.targetPrefix}cc" \
-      --replace-fail "LDCC=g++" "LDCC=${stdenv.cc.targetPrefix}c++"
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-    mupdf
-    SDL2
-    re2c
-    freetype
-    jbig2dec
-    harfbuzz
-    openjpeg
-    gumbo
-    libjpeg
-  ];
-
-  src = fetchFromGitHub {
-    owner = "let-def";
-    repo = "texpresso";
-    rev = "c42a5912f501f180984840fa8adf9ffc09c5ac13";
-    hash = "sha256-T/vou7OcGtNoodCrznmjBLxg6ZAFDCjhpYgNyZaf44g=";
-  };
-
-  buildFlags = [ "texpresso" ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-Wno-error=implicit-function-declaration"
-    ]
-  );
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm0755 -t "$out/bin/" "build/${pname}"
-    runHook postInstall
-  '';
-
-  # needs to have texpresso-tonic on its path
-  postInstall = ''
-    wrapProgram $out/bin/texpresso \
-      --prefix PATH : ${lib.makeBinPath [ passthru.tectonic ]}
-  '';
-
-  passthru = {
-    tectonic = callPackage ./tectonic.nix { };
-    updateScript = writeScript "update-texpresso" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl jq nix-update
-
-      tectonic_version="$(curl -s "https://api.github.com/repos/let-def/texpresso/contents/tectonic" | jq -r '.sha')"
-      nix-update --version=branch texpresso
-      nix-update --version=branch=$tectonic_version texpresso.tectonic
-    '';
-  };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Live rendering and error reporting for LaTeX";
-    maintainers = with lib.maintainers; [ nickhu ];
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
deleted file mode 100644
index 515fc53cf3cb..000000000000
--- a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  tectonic-unwrapped,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-tectonic-unwrapped.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    pname = "texpresso-tonic";
-    version = "0.15.0-unstable-2024-04-19";
-    src = fetchFromGitHub {
-      owner = "let-def";
-      repo = "tectonic";
-      rev = "b38cb3b2529bba947d520ac29fbb7873409bd270";
-      hash = "sha256-ap7fEPHsASAphIQkjcvk1CC7egTdxaUh7IpSS5os4W8=";
-      fetchSubmodules = true;
-    };
-    useFetchCargoVendor = true;
-    cargoHash = "sha256-mqhbIv5r/5EDRDfP2BymXv9se2NCKxzRGqNqwqbD9A0=";
-    # rebuild cargoDeps by hand because `.overrideAttrs cargoHash`
-    # does not reconstruct cargoDeps (a known limitation):
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit (finalAttrs) src;
-      name = "${finalAttrs.pname}-${finalAttrs.version}";
-      hash = finalAttrs.cargoHash;
-      patches = finalAttrs.cargoPatches;
-    };
-    # binary has a different name, bundled tests won't work
-    doCheck = false;
-    postInstall = ''
-      ${prevAttrs.postInstall or ""}
-
-      # Remove the broken `nextonic` symlink
-      # It points to `tectonic`, which doesn't exist because the exe is
-      # renamed to texpresso-tonic
-      rm $out/bin/nextonic
-    '';
-    meta = prevAttrs.meta // {
-      mainProgram = "texpresso-tonic";
-    };
-  }
-)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 275402d35146..77b36e2496e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10623,8 +10623,6 @@ with pkgs;
     fmt = fmt_11;
   };
 
-  texpresso = callPackage ../tools/typesetting/tex/texpresso { };
-
   tinyxml = tinyxml2;
 
   tinyxml2 = callPackage ../development/libraries/tinyxml/2.6.2.nix { };
