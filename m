From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] efibootmgr: split man output
Date: Mon, 15 Jul 2024 17:45:13 +0000
Message-ID: <327436.patch.612f242c1d2d@nixpkgs.nixlore.dev>
In-Reply-To: <327436@nixpkgs.nixlore.dev>
References: <327436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327436/commits/612f242c1d2d7299b96269fad951e2cef3d417c6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibootmgr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index c4bf04b5db32..f53ea4a6abf5 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "efibootmgr";
   version = "18";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   src = fetchFromGitHub {
     owner = "rhboot";
     repo = "efibootmgr";
