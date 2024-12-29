From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lips: update script
Date: Sun, 29 Dec 2024 18:29:19 +0000
Message-ID: <369206.patch.06077372e863@nixpkgs.nixlore.dev>
In-Reply-To: <369206@nixpkgs.nixlore.dev>
References: <369206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369206/commits/06077372e863e1989311c3cf4f7b9a98cd350403
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lips/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/lips/package.nix b/pkgs/by-name/li/lips/package.nix
index 447a3b467a15..0fc73bc0e46c 100644
--- a/pkgs/by-name/li/lips/package.nix
+++ b/pkgs/by-name/li/lips/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
@@ -26,6 +27,10 @@ buildNpmPackage rec {
     versionCheckHook
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Powerful Scheme based Lisp in JavaScript";
     homepage = "https://lips.js.org";
