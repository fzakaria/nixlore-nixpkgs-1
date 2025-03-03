From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] saxon: use installPhase instead of buildCommand
Date: Mon, 03 Mar 2025 23:00:37 +0000
Message-ID: <386860.patch.8a8dab4758bc@nixpkgs.nixlore.dev>
In-Reply-To: <386860@nixpkgs.nixlore.dev>
References: <386860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386860/commits/8a8dab4758bc503f8df90dd712b1db5c4f17b4b3
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/java/saxon/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
index f0e34478e01e..e7d5cd8798a9 100644
--- a/pkgs/development/libraries/java/saxon/default.nix
+++ b/pkgs/development/libraries/java/saxon/default.nix
@@ -37,8 +37,9 @@ let
         inherit pname version src;
 
         nativeBuildInputs = [ unzip ];
+        dontUnpack = true;
 
-        buildCommand = ''
+        installPhase = ''
           unzip $src -d $out
           mkdir -p $out/bin $out/share $out/share/java
           cp -s "$out"/*.jar "$out/share/java/"  # */
