From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvazaar: Fix build on FreeBSD
Date: Sun, 23 Feb 2025 08:28:48 +0000
Message-ID: <384458.patch.cdd175caa067@nixpkgs.nixlore.dev>
In-Reply-To: <384458@nixpkgs.nixlore.dev>
References: <384458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384458/commits/cdd175caa0676a290fbae686cfa736983aa7243c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kv/kvazaar/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/kv/kvazaar/package.nix b/pkgs/by-name/kv/kvazaar/package.nix
index 9fe102f82d5c..519c5f81d773 100644
--- a/pkgs/by-name/kv/kvazaar/package.nix
+++ b/pkgs/by-name/kv/kvazaar/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchFromGitHub,
   gitUpdater,
   testers,
@@ -18,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-d/OkX18nyHSQXJgNhBtiCLb/Fe8Y/MpddXxLpNMZiXI=";
   };
 
+  # https://github.com/ultravideo/kvazaar/pull/426
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail 'NOT LINUX' 'NOT LINUX AND NOT BSD'
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   outputs = [
