From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] barebox: remove rec
Date: Sun, 15 Jun 2025 15:20:38 +0000
Message-ID: <416994.patch.3004b4f781c3@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/3004b4f781c37e9934be9c9a28f34c41932ca144
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the finalAttrs pattern to access the version inside of fetchurl
instead.
---
 pkgs/misc/barebox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
index 6d8a05da23ff..65f05d7a8086 100644
--- a/pkgs/misc/barebox/default.nix
+++ b/pkgs/misc/barebox/default.nix
@@ -21,13 +21,13 @@ let
       extraMeta ? { },
       ...
     }@args:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation (finalAttrs: {
       pname = "barebox-${defconfig}";
 
       version = "2026.06.1";
 
       src = fetchurl {
-        url = "https://www.barebox.org/download/barebox-${version}.tar.bz2";
+        url = "https://www.barebox.org/download/barebox-${finalAttrs.version}.tar.bz2";
         sha256 = "sha256-h1KzdSgZ7EqvhIodBt8FJCpklUUl+xW2zwezw91+vX8=";
       };
 
@@ -83,7 +83,7 @@ let
           maintainers = with maintainers; [ emantor ];
         }
         // extraMeta;
-    }
+    })
     // removeAttrs args [ "extraMeta" ]
   );
 in
