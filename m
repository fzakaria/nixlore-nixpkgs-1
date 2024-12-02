From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x264: generate version number during `configurePhase`
Date: Mon, 02 Dec 2024 06:08:18 +0000
Message-ID: <360985.patch.8e868a42d785@nixpkgs.nixlore.dev>
In-Reply-To: <360985@nixpkgs.nixlore.dev>
References: <360985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360985/commits/8e868a42d785bd63c86fc33c628da54fbed40e5e
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x264's configure script runs a shell script to populate version info in
x264_config.h. The version number is used in various places, including
`x264 --version` and `x264 --help`. If Git is not present, a hardcoded
version based on the current API version is used instead.

Update the derivation to patch x264_config.h during `configurePhase`
based on the package version. This allows x264 to be built with version
info without depending on Git.

Before:

```
$ x264 --version
x264 0.164.x
built on Jan  1 1980, clang: 16.0.6
x264 configuration: --chroma-format=all
libx264 configuration: --chroma-format=all
x264 license: GPL version 2 or later

$ x264 --help | head -n 1
x264 core:164
```

Git (`leaveDotGit` + `git` in `nativeBuildInputs`):

```
$ x264 --version
x264 0.164.3108 31e19f9
built on Jan  1 1980, clang: 16.0.6
x264 configuration: --chroma-format=all
libx264 configuration: --chroma-format=all
x264 license: GPL version 2 or later

$ x264 --help | head -n 1
x264 core:164 r3108 31e19f9
```

After:

```
$ x264 --version
x264 0.164.3108 31e19f9
built on Jan  1 1980, clang: 16.0.6
x264 configuration: --chroma-format=all
libx264 configuration: --chroma-format=all
x264 license: GPL version 2 or later

$ x264 --help | head -n 1
x264 core:164 r3108 31e19f9
```
---
 pkgs/by-name/x2/x264/package.nix | 152 ++++++++++++++++++-------------
 1 file changed, 90 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/x2/x264/package.nix b/pkgs/by-name/x2/x264/package.nix
index 6a3c1d7afaa5..c1d80047106b 100644
--- a/pkgs/by-name/x2/x264/package.nix
+++ b/pkgs/by-name/x2/x264/package.nix
@@ -6,67 +6,95 @@
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation {
-  pname = "x264";
-  version = "0-unstable-2025-01-03";
-
-  src = fetchFromGitLab {
-    domain = "code.videolan.org";
-    owner = "videolan";
-    repo = "x264";
-    rev = "373697b467f7cd0af88f1e9e32d4f10540df4687";
-    hash = "sha256-WWtS/UfKA4i1yakHErUnyT/3/+Wy2H5F0U0CmxW4ick=";
-  };
-
-  patches = [
-    # Upstream ./configure greps for (-mcpu|-march|-mfpu) in CFLAGS, which in nix
-    # is put in the cc wrapper anyway.
-    ./disable-arm-neon-default.patch
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace Makefile --replace-fail \
-      '$(if $(STRIP), $(STRIP) -x $@)' '$(if $(STRIP), $(STRIP) -S $@)'
-  '';
-
-  enableParallelBuilding = true;
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  preConfigure =
-    lib.optionalString stdenv.hostPlatform.isx86 ''
-      # `AS' is set to the binutils assembler, but we need nasm
-      unset AS
-    ''
-    + lib.optionalString stdenv.hostPlatform.isAarch ''
-      export AS=$CC
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionParts = lib.strings.splitString " " finalAttrs.version;
+
+    versionNumberParts = lib.strings.splitString "." (lib.lists.head versionParts);
+    # X264_BUILD in x264_config.h
+    apiVersion = lib.lists.elemAt versionNumberParts 1;
+    # X264_REV in x264_config.h
+    numCommits = lib.lists.last versionNumberParts;
+
+    gitRevision = lib.lists.last versionParts;
+  in
+  {
+    pname = "x264";
+    # X264_POINTVER in x264_config.h
+    version = "0.164.3204 373697b";
+
+    src = fetchFromGitLab {
+      domain = "code.videolan.org";
+      owner = "videolan";
+      repo = "x264";
+      rev = gitRevision;
+      hash = "sha256-WWtS/UfKA4i1yakHErUnyT/3/+Wy2H5F0U0CmxW4ick=";
+    };
+
+    patches = [
+      # Upstream ./configure greps for (-mcpu|-march|-mfpu) in CFLAGS, which in nix
+      # is put in the cc wrapper anyway.
+      ./disable-arm-neon-default.patch
+    ];
+
+    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace Makefile --replace-fail \
+        '$(if $(STRIP), $(STRIP) -x $@)' '$(if $(STRIP), $(STRIP) -S $@)'
     '';
 
-  configureFlags =
-    lib.optional enableShared "--enable-shared"
-    ++ lib.optional (!stdenv.hostPlatform.isi686) "--enable-pic"
-    ++ lib.optional (
-      stdenv.buildPlatform != stdenv.hostPlatform
-    ) "--cross-prefix=${stdenv.cc.targetPrefix}";
-
-  makeFlags = [
-    "BASHCOMPLETIONSDIR=$(out)/share/bash-completion/completions"
-    "install-bashcompletion"
-    "install-lib-shared"
-  ];
-
-  nativeBuildInputs = lib.optional stdenv.hostPlatform.isx86 nasm;
-
-  meta = with lib; {
-    description = "Library for encoding H264/AVC video streams";
-    mainProgram = "x264";
-    homepage = "http://www.videolan.org/developers/x264.html";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix ++ platforms.windows;
-    maintainers = [ ];
-  };
-}
+    enableParallelBuilding = true;
+
+    outputs = [
+      "out"
+      "lib"
+      "dev"
+    ];
+
+    preConfigure =
+      lib.optionalString stdenv.hostPlatform.isx86 ''
+        # `AS' is set to the binutils assembler, but we need nasm
+        unset AS
+      ''
+      + lib.optionalString stdenv.hostPlatform.isAarch ''
+        export AS=$CC
+      '';
+
+    configureFlags =
+      lib.optional enableShared "--enable-shared"
+      ++ lib.optional (!stdenv.hostPlatform.isi686) "--enable-pic"
+      ++ lib.optional (
+        stdenv.buildPlatform != stdenv.hostPlatform
+      ) "--cross-prefix=${stdenv.cc.targetPrefix}";
+
+    postConfigure = ''
+      substituteInPlace x264_config.h --replace-fail \
+        "X264_VERSION \"\"" "X264_VERSION \" r${numCommits} ${gitRevision}\""
+
+      substituteInPlace x264_config.h --replace-fail \
+        "X264_POINTVER \"0.${apiVersion}.x\"" "X264_POINTVER \"${finalAttrs.version}\""
+
+      cat << EOF >> x264_config.h
+      #define X264_REV ${numCommits}
+      #define X264_REV_DIFF 0
+      EOF
+    '';
+
+    makeFlags = [
+      "BASHCOMPLETIONSDIR=$(out)/share/bash-completion/completions"
+      "install-bashcompletion"
+      "install-lib-shared"
+    ];
+
+    nativeBuildInputs = lib.optional stdenv.hostPlatform.isx86 nasm;
+
+    meta = with lib; {
+      description = "Library for encoding H264/AVC video streams";
+      mainProgram = "x264";
+      homepage = "http://www.videolan.org/developers/x264.html";
+      license = licenses.gpl2Plus;
+      platforms = platforms.unix ++ platforms.windows;
+      maintainers = [ ];
+    };
+  }
+)
