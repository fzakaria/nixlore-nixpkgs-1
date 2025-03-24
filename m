From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chmlib: Fix build on darwin
Date: Mon, 24 Mar 2025 11:32:43 +0000
Message-ID: <392687.patch.493bda5ef0f9@nixpkgs.nixlore.dev>
In-Reply-To: <392687@nixpkgs.nixlore.dev>
References: <392687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392687/commits/493bda5ef0f93cfa9596c3c88b9887788b056e2d
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chmlib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chmlib/package.nix b/pkgs/by-name/ch/chmlib/package.nix
index 0fe9b47aea64..6af88b2a2c3a 100644
--- a/pkgs/by-name/ch/chmlib/package.nix
+++ b/pkgs/by-name/ch/chmlib/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
+  env = {
     NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
   };
 
