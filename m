From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmsh: Backport warning fix
Date: Sat, 04 Jan 2025 08:16:40 +0000
Message-ID: <370801.patch.754a03639ed9@nixpkgs.nixlore.dev>
In-Reply-To: <370801@nixpkgs.nixlore.dev>
References: <370801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370801/commits/754a03639ed9e300afd10317d423513823534580
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This previously failed to build with:

```
/build/gmsh-4.13.1-source/contrib/metis/GKlib/string.c: In function 'gk_str2time':
/build/gmsh-4.13.1-source/contrib/metis/GKlib/string.c:506:7: error: implicit declaration of function 'strptime'; did you mean 'strftime'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 506 |   if (strptime(str, "%m/%d/%Y %H:%M:%S", &time) == NULL)
     |       ^~~~~~~~
     |       strftime
 ```
---
 pkgs/by-name/gm/gmsh/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 7187d7299d1d..06424449faa3 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -59,6 +59,10 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./fix-python.patch
+    (fetchurl {
+      url = "https://gitlab.onelab.info/gmsh/gmsh/-/commit/7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd.diff";
+      hash = "sha256-h3+skISCXYNfxe0BtdAEFwbQwGNdXq6pPyhNXAx7WW0=";
+    })
   ];
 
   postPatch = ''
