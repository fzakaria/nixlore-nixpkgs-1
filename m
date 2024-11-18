From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nv-codec-headers: multiple-version support
Date: Mon, 18 Nov 2024 02:19:40 +0000
Message-ID: <356852.patch.e332baeef0ce@nixpkgs.nixlore.dev>
In-Reply-To: <356852@nixpkgs.nixlore.dev>
References: <356852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356852/commits/e332baeef0ceaa68a58cd96ad942e5d20f49bd8a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a proof-of-concept for a multiple-version package.

Since nv-codec-headers is a very simple package - it just throws files into the
final destination -, it is easily parameterizable.

After some experimentation, I decided to put all the packages inside
`passthru.versions`. This way any of them can be reached by calling
`nv-codec-headers.passthru.v<major version>`.
---
 .../make-nv-codec-headers.nix                 |  34 ++++++
 pkgs/by-name/nv/nv-codec-headers/package.nix  | 111 +++++++++++++-----
 pkgs/by-name/nv/nv-codec-headers/sources.nix  |  42 -------
 pkgs/top-level/all-packages.nix               |   8 +-
 4 files changed, 120 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/nv/nv-codec-headers/make-nv-codec-headers.nix
 delete mode 100644 pkgs/by-name/nv/nv-codec-headers/sources.nix

diff --git a/pkgs/by-name/nv/nv-codec-headers/make-nv-codec-headers.nix b/pkgs/by-name/nv/nv-codec-headers/make-nv-codec-headers.nix
new file mode 100644
index 000000000000..fd50344d2f5c
--- /dev/null
+++ b/pkgs/by-name/nv/nv-codec-headers/make-nv-codec-headers.nix
@@ -0,0 +1,34 @@
+{
+  pname,
+  version,
+  hash,
+}:
+
+{
+  lib,
+  fetchgit,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  src = fetchgit {
+    url = "https://git.videolan.org/git/ffmpeg/nv-codec-headers.git";
+    rev = "n${version}";
+    inherit hash;
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    homepage = "https://ffmpeg.org/";
+    description = "FFmpeg version of headers for NVENC - version ${version}";
+    downloadPage = "https://git.videolan.org/?p=ffmpeg/nv-codec-headers.git";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/nv/nv-codec-headers/package.nix b/pkgs/by-name/nv/nv-codec-headers/package.nix
index c1183935b91c..527a45da0840 100644
--- a/pkgs/by-name/nv/nv-codec-headers/package.nix
+++ b/pkgs/by-name/nv/nv-codec-headers/package.nix
@@ -1,38 +1,91 @@
 {
   lib,
-  callPackage,
+  fetchgit,
   stdenvNoCC,
-  # Configurable options
-  majorVersion ? "9",
-}:
+}@args:
 
 let
-  sources = callPackage ./sources.nix { };
-  pick = {
-    "8" = sources.nv-codec-headers-8;
-    "9" = sources.nv-codec-headers-9;
-    "10" = sources.nv-codec-headers-10;
-    "11" = sources.nv-codec-headers-11;
-    "12" = sources.nv-codec-headers-12;
-  }.${majorVersion};
-in
-stdenvNoCC.mkDerivation {
-  inherit (pick) pname version src;
+  mkNvCodecHeaders =
+    {
+      pname ? "nv-codec-headers",
+      version,
+      hash,
+    }:
+    args:
+    import ./make-nv-codec-headers.nix {
+      inherit pname version hash;
+    } args;
 
-  makeFlags = [
-    "PREFIX=$(out)"
-  ];
+  v8 =
+    (mkNvCodecHeaders {
+      version = "8.2.15.2";
+      hash = "sha256-TKYT8vXqnUpq+M0grDeOR37n/ffqSWDYTrXIbl++BG4=";
+    } args)
+    // {
+      passthru = {
+        inherit versions;
+      };
+    };
 
-  passthru = {
-    inherit sources;
-  };
+  v9 =
+    (mkNvCodecHeaders {
+      version = "9.1.23.1";
+      hash = "sha256-kF5tv8Nh6I9x3hvSAdKLakeBVEcIiXFY6o6bD+tY2/U=";
+    } args)
+    // {
+      passthru = {
+        inherit versions;
+      };
+    };
+
+  v10 =
+    (mkNvCodecHeaders {
+      version = "10.0.26.2";
+      hash = "sha256-BfW+fmPp8U22+HK0ZZY6fKUjqigWvOBi6DmW7SSnslg=";
+    } args)
+    // {
+      passthru = {
+        inherit versions;
+      };
+    };
+
+  v11 =
+    (mkNvCodecHeaders {
+      version = "11.1.5.2";
+      hash = "sha256-KzaqwpzISHB7tSTruynEOJmSlJnAFK2h7/cRI/zkNPk=";
+    } args)
+    // {
+      passthru = {
+        inherit versions;
+      };
+    };
 
-  meta = {
-    description = "FFmpeg version of headers for NVENC - major version ${pick.version}";
-    homepage = "https://ffmpeg.org/";
-    downloadPage = "https://git.videolan.org/?p=ffmpeg/nv-codec-headers.git";
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.all;
+  v12 =
+    (mkNvCodecHeaders {
+      version = "12.1.14.0";
+      hash = "sha256-WJYuFmMGSW+B32LwE7oXv/IeTln6TNEeXSkquHh85Go=";
+    } args)
+    // {
+      passthru = {
+        inherit versions;
+      };
+    };
+
+  # v9 is default because of ffmpeg and handbrake packages; in the future we
+  # should modify them so that they call nv-codec-headers-9 directly instead
+  default = v9;
+  latest = v12;
+
+  versions = {
+    inherit
+      v8
+      v9
+      v10
+      v11
+      v12
+      default
+      latest
+      ;
   };
-}
+in
+default
diff --git a/pkgs/by-name/nv/nv-codec-headers/sources.nix b/pkgs/by-name/nv/nv-codec-headers/sources.nix
deleted file mode 100644
index cc3d1bce5a61..000000000000
--- a/pkgs/by-name/nv/nv-codec-headers/sources.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  fetchgit,
-}:
-
-let
-  nv-codec-headers-template =
-    {
-      version,
-      hash,
-    }:
-    {
-      pname = "nv-codec-headers";
-      inherit version;
-      src = fetchgit {
-        url = "https://git.videolan.org/git/ffmpeg/nv-codec-headers.git";
-        rev = "n${version}";
-        inherit hash;
-      };
-    };
-in
-{
-  nv-codec-headers-8 = nv-codec-headers-template {
-    version = "8.2.15.2";
-    hash = "sha256-TKYT8vXqnUpq+M0grDeOR37n/ffqSWDYTrXIbl++BG4=";
-  };
-  nv-codec-headers-9 = nv-codec-headers-template {
-    version = "9.1.23.1";
-    hash = "sha256-kF5tv8Nh6I9x3hvSAdKLakeBVEcIiXFY6o6bD+tY2/U=";
-  };
-  nv-codec-headers-10 = nv-codec-headers-template {
-    version = "10.0.26.2";
-    hash = "sha256-BfW+fmPp8U22+HK0ZZY6fKUjqigWvOBi6DmW7SSnslg=";
-  };
-  nv-codec-headers-11 = nv-codec-headers-template {
-    version = "11.1.5.2";
-    hash = "sha256-KzaqwpzISHB7tSTruynEOJmSlJnAFK2h7/cRI/zkNPk=";
-  };
-  nv-codec-headers-12 = nv-codec-headers-template {
-    version = "12.1.14.0";
-    hash = "sha256-WJYuFmMGSW+B32LwE7oXv/IeTln6TNEeXSkquHh85Go=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38982497a655..6ec1b6be7590 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10455,10 +10455,10 @@ with pkgs;
   nuspell = callPackage ../development/libraries/nuspell { };
   nuspellWithDicts = dicts: callPackage ../development/libraries/nuspell/wrapper.nix { inherit dicts; };
 
-  nv-codec-headers-9 = nv-codec-headers.override { majorVersion = "9"; };
-  nv-codec-headers-10 = nv-codec-headers.override { majorVersion = "10"; };
-  nv-codec-headers-11 = nv-codec-headers.override { majorVersion = "11"; };
-  nv-codec-headers-12 = nv-codec-headers.override { majorVersion = "12"; };
+  nv-codec-headers-9 = nv-codec-headers.passthru.versions.v9;
+  nv-codec-headers-10 = nv-codec-headers.passthru.versions.v10;
+  nv-codec-headers-11 = nv-codec-headers.passthru.versions.v11;
+  nv-codec-headers-12 = nv-codec-headers.passthru.versions.v12;
 
   nvidiaCtkPackages =
     callPackage ../by-name/nv/nvidia-container-toolkit/packages.nix
