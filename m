From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] simutrans: meta not in passthru
Date: Wed, 01 May 2024 23:52:15 +0000
Message-ID: <308395.patch.06f2b29d6288@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/06f2b29d6288294de4ca3014618b00dfacadb365
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 5dc7e54b380b..9c34c876b859 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -344,11 +344,13 @@ let
         '';
 
       strip = false;
-      passthru.meta = simutrans-bin.meta // {
-        hydraPlatforms = [ ];
-      };
+
       passthru.bin = simutrans-bin;
       passthru.pakSpec = pakSpec;
+
+      meta = simutrans-bin.meta // {
+        hydraPlatforms = [ ];
+      };
     };
 
   simutrans-bin = stdenv.mkDerivation {
