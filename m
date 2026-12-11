From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] avrdude: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:36:00 +0000
Message-ID: <601018.patch.bb266866d445@nixpkgs.nixlore.dev>
In-Reply-To: <601018@nixpkgs.nixlore.dev>
References: <601018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601018/commits/bb266866d445c978dca26470b26d7a51c1765f85
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avrdude/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/av/avrdude/package.nix b/pkgs/by-name/av/avrdude/package.nix
index ed44f2c884f5..b61cb813aec0 100644
--- a/pkgs/by-name/av/avrdude/package.nix
+++ b/pkgs/by-name/av/avrdude/package.nix
@@ -3,6 +3,7 @@
   callPackage,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   bison,
   flex,
@@ -40,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-QE41ncnn8t55TYe7ypKYPjo9C2ioxuFXN3nFiYlvpEo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     bison
@@ -54,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of elf2tag
     (if useElfutils then elfutils else finalAttrs.finalPackage.passthru.libelf)
     hidapi
     libusb1
