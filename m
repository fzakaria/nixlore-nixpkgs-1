From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] monolith: mark darwin as broken and fix license
Date: Fri, 06 Sep 2024 19:50:13 +0000
Message-ID: <340178.patch.90abf6e0dbe4@nixpkgs.nixlore.dev>
In-Reply-To: <340178@nixpkgs.nixlore.dev>
References: <340178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340178/commits/90abf6e0dbe4f59eca9cfc2c7b539ca643d68ccc
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/monolith/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/monolith/default.nix b/pkgs/tools/backup/monolith/default.nix
index df6bbe839475..c1c9842fbf19 100644
--- a/pkgs/tools/backup/monolith/default.nix
+++ b/pkgs/tools/backup/monolith/default.nix
@@ -33,7 +33,9 @@ rustPlatform.buildRustPackage rec {
     description = "Bundle any web page into a single HTML file";
     mainProgram = "monolith";
     homepage = "https://github.com/Y2Z/monolith";
-    license = licenses.unlicense;
+    license = licenses.cc0;
+    platforms = lib.platforms.unix;
+    broken = stdenv.isDarwin;
     maintainers = with maintainers; [ Br1ght0ne ];
   };
 }
