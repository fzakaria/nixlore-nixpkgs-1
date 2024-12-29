From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardinfo2: fix meta.mainProgram
Date: Sun, 29 Dec 2024 10:56:14 +0000
Message-ID: <369075.patch.2826388e547d@nixpkgs.nixlore.dev>
In-Reply-To: <369075@nixpkgs.nixlore.dev>
References: <369075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369075/commits/2826388e547dbf9fba98c51a4f05ae288101d3d5
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardinfo2 had meta.mainProgram errorneously set to "hardinfo" instead of
"hardinfo2", which is the actual executable.
---
 pkgs/by-name/ha/hardinfo2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 205894201b05..57640b3a6a73 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -90,6 +90,6 @@ stdenv.mkDerivation (finalAtrs: {
     ];
     maintainers = with lib.maintainers; [ sigmanificient ];
     platforms = lib.platforms.linux;
-    mainProgram = "hardinfo";
+    mainProgram = "hardinfo2";
   };
 })
