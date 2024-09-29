From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarab: Test version string
Date: Sun, 29 Sep 2024 00:48:12 +0000
Message-ID: <345209.patch.b7271db42f71@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209/commits/b7271db42f71c24af51934ee17e19aaa8c038326
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarab/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scarab/package.nix b/pkgs/by-name/sc/scarab/package.nix
index d4ce9c22f943..597945fc455b 100644
--- a/pkgs/by-name/sc/scarab/package.nix
+++ b/pkgs/by-name/sc/scarab/package.nix
@@ -7,6 +7,8 @@
   icoutils,
   makeDesktopItem,
   dotnetCorePackages,
+  scarab,
+  testers,
 }:
 
 buildDotnetModule rec {
@@ -62,7 +64,10 @@ buildDotnetModule rec {
     })
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests.version = testers.testVersion { package = scarab; };
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Hollow Knight mod installer and manager";
