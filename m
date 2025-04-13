From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orthanc: 1.12.6 -> 1.12.7
Date: Sun, 13 Apr 2025 21:28:54 +0000
Message-ID: <398450.patch.ae2efd9a54af@nixpkgs.nixlore.dev>
In-Reply-To: <398450@nixpkgs.nixlore.dev>
References: <398450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398450/commits/ae2efd9a54afb0669c4e434846b74b3c9111acaa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc/add-missing-include.patch | 10 ----------
 pkgs/by-name/or/orthanc/package.nix               | 10 ++--------
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/by-name/or/orthanc/add-missing-include.patch

diff --git a/pkgs/by-name/or/orthanc/add-missing-include.patch b/pkgs/by-name/or/orthanc/add-missing-include.patch
deleted file mode 100644
index 48ada55a9ece..000000000000
--- a/pkgs/by-name/or/orthanc/add-missing-include.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff -r cba3e8ca3a87 OrthancServer/Sources/OrthancInitialization.cpp
---- a/Sources/OrthancInitialization.cpp   Tue Mar 11 10:46:15 2025 +0100
-+++ b/Sources/OrthancInitialization.cpp   Thu Mar 13 18:20:00 2025 +0100
-@@ -59,6 +59,7 @@
- #    undef __FILE__
- #    define __FILE__ __ORTHANC_FILE__
- #  endif
-+#  include <google/protobuf/stubs/common.h>
- #  include <google/protobuf/any.h>
- #endif
diff --git a/pkgs/by-name/or/orthanc/package.nix b/pkgs/by-name/or/orthanc/package.nix
index 31ec189162b5..8b2099a10274 100644
--- a/pkgs/by-name/or/orthanc/package.nix
+++ b/pkgs/by-name/or/orthanc/package.nix
@@ -28,20 +28,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orthanc";
-  version = "1.12.6";
+  version = "1.12.7";
 
   src = fetchhg {
     url = "https://orthanc.uclouvain.be/hg/orthanc/";
     rev = "Orthanc-${finalAttrs.version}";
-    hash = "sha256-1ztA95PiCGL1oD6zVfsEhwrwGNID13/NcyZDD3eHYv0=";
+    hash = "sha256-aWUA8cCnWff5Tl8PWGJJtERlGh4GX4a8hTG9E2ADG9k=";
   };
 
-  patches = [
-    # Without this patch, the build fails to find `GOOGLE_PROTOBUF_VERIFY_VERSION`
-    # The patch has been included upstream, it need to be removed in the next release.
-    ./add-missing-include.patch
-  ];
-
   outputs = [
     "out"
     "dev"
