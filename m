From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] retroarch-{bare,free}: use lib instead of builtins
Date: Sat, 23 Nov 2024 11:45:01 +0000
Message-ID: <358405.patch.3d616665d6df@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/3d616665d6df74d912b1a2a099f782e104bf03a9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2014e774b4bd..dbd6ab2e5bec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1461,22 +1461,22 @@ with pkgs;
   # includes only cores for platform with free licenses
   retroarch-free = retroarch.withCores (
     cores:
-      builtins.filter
+      lib.filter
         (c:
           (c ? libretroCore)
           && (lib.meta.availableOn stdenv.hostPlatform c)
           && (!c.meta.unfree))
-        (builtins.attrValues cores)
+        (lib.attrValues cores)
   );
 
   # includes all cores for platform (including ones with non-free licenses)
   retroarch-full = retroarch.withCores (
     cores:
-      builtins.filter
+      lib.filter
         (c:
           (c ? libretroCore)
           && (lib.meta.availableOn stdenv.hostPlatform c))
-        (builtins.attrValues cores)
+        (lib.attrValues cores)
   );
 
   wrapRetroArch = retroarch-bare.wrapper;
