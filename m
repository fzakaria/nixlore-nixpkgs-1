From: "viitorags" <vitorgabriels1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pokemon-colorscripts: Apply review suggestions
Date: Fri, 30 May 2025 20:52:01 +0000
Message-ID: <412473.patch.987d604b8716@nixpkgs.nixlore.dev>
In-Reply-To: <412473@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473/commits/987d604b8716ce064651ed7e6659e8b0c9669c93
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Use SRI hash for src.
- Update version string format to "0-unstable-YYYY-MM-DD".
- Change substituteInPlace to use --replace-fail.
- Remove explicit declaration from pkgs/top-level/all-packages.nix.
(Note: installPhase mkdir -p retained as per testing)
---
 pkgs/by-name/po/pokemon-colorscripts/package.nix | 6 +++---
 pkgs/top-level/all-packages.nix                  | 2 --
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
index 1b6901ad340f..38e122d0e3c1 100644
--- a/pkgs/by-name/po/pokemon-colorscripts/package.nix
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -8,20 +8,20 @@
 
 stdenv.mkDerivation {
   pname = "pokemon-colorscripts";
-  version = "2024-10-19-8fab453";
+  version = "0-unstable-2024-10-19";
 
   src = fetchFromGitLab {
     owner = "phoneybadger";
     repo = "pokemon-colorscripts";
     rev = "8fab453f15eeb20cbae61e297698e2a892a690b9";
-    sha256 = "19bybxbdid0xf92sz4w8i0rcjf0xr0v0yjrchnbjvvddfaj6d9c0";
+    hash = "sha256-gKVmpHKt7S2XhSxLDzbIHTjJMoiIk69Fch202FZffqU=";
   };
 
   # nativeBuildInputs = [ patchShebangs ];
 
   postPatch = ''
     patchShebangs ./install.sh
-    substituteInPlace install.sh --replace /usr/local $out
+    substituteInPlace install.sh --replace-fail "/usr/local" "$out"
   '';
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eb4de781857..e5d3682cdcca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2365,8 +2365,6 @@ with pkgs;
     electron = electron_35;
   };
 
-  pokemon-colorscripts = callPackage ../by-name/po/pokemon-colorscripts/package.nix { };
-
   pixcat = with python3Packages; toPythonApplication pixcat;
 
   pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
