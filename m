From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcm2niix: 1.0.20240202 -> 1.0.20241211
Date: Wed, 11 Dec 2024 03:52:24 +0000
Message-ID: <364108.patch.161f74d0db3a@nixpkgs.nixlore.dev>
In-Reply-To: <364108@nixpkgs.nixlore.dev>
References: <364108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364108/commits/161f74d0db3ae6d379b7737c5f15b421a668c26a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcm2niix/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dc/dcm2niix/package.nix b/pkgs/by-name/dc/dcm2niix/package.nix
index 58f46098e6a0..4beea56973bc 100644
--- a/pkgs/by-name/dc/dcm2niix/package.nix
+++ b/pkgs/by-name/dc/dcm2niix/package.nix
@@ -16,21 +16,21 @@ let
   cloudflareZlib = fetchFromGitHub {
     owner = "ningfei";
     repo = "zlib";
-    # HEAD revision of the gcc.amd64 branch on 2023-03-28. Reminder to update
+    # HEAD revision of the gcc.amd64 branch on 2025-01-05. Reminder to update
     # whenever bumping package version.
-    rev = "f49b13c3380cf9677ae9a93641ebc6f770899def";
-    sha256 = "sha256-8HNFUGx2uuEb8UrGUiqkN+uVDX83YIisT2uO1Z7GCxc=";
+    rev = "1cb075520d254005cde193982f1856b877fd39d8";
+    hash = "sha256-1+V7XwYOYqSzcFK86V+gDILGwAqKGQ+HSlXphWtqSvk=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.20240202";
+  version = "1.0.20241211";
   pname = "dcm2niix";
 
   src = fetchFromGitHub {
     owner = "rordenlab";
     repo = "dcm2niix";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vJUPv/6KNCsU8UjwfktHdTlsweG7+UGgAEZeESfBkD8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NpvtMCcyVfYlnvXjyvTDsa71IxUhi8FepX82qRSG7TA=";
   };
 
   patches = lib.optionals withCloudflareZlib [
