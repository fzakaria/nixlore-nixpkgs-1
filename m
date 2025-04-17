From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passes: fix reference to zint
Date: Thu, 17 Apr 2025 07:03:28 +0000
Message-ID: <399403.patch.209916c58ee0@nixpkgs.nixlore.dev>
In-Reply-To: <399403@nixpkgs.nixlore.dev>
References: <399403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399403/commits/209916c58ee0383c10ec093cf8b750ad418ca5a4
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zint.lib was split out in 29a546bbf5a6f2097e8b71546ef714976493ef87
---
 pkgs/by-name/pa/passes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
index c856dd3d6e71..5d0e37b8d651 100644
--- a/pkgs/by-name/pa/passes/package.nix
+++ b/pkgs/by-name/pa/passes/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace src/model/meson.build \
-      --replace-fail /app/lib ${zint}/lib
+      --replace-fail /app/lib ${lib.getLib zint}/lib
   '';
 
   strictDeps = true;
