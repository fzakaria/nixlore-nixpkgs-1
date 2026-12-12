From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libcifpp: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:39:41 +0000
Message-ID: <601194.patch.00bbfd8bd9ca@nixpkgs.nixlore.dev>
In-Reply-To: <601194@nixpkgs.nixlore.dev>
References: <601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601194/commits/00bbfd8bd9cac6f0178af422c0fc02b689d42d9f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcifpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libcifpp/package.nix b/pkgs/by-name/li/libcifpp/package.nix
index 9d1311cce6d5..076b045d71bc 100644
--- a/pkgs/by-name/li/libcifpp/package.nix
+++ b/pkgs/by-name/li/libcifpp/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   boost,
   cmake,
   fetchFromGitHub,
@@ -19,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cfyou+R0VrAfYM8ez5myZkDKO5VfB9WAQF+amy3oRzU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
@@ -27,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of update-libcifpp-data
     boost
     eigen
     zlib
