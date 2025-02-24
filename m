From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geant4: silence failure to initialize GEANT4_DATA_DIR
Date: Mon, 24 Feb 2025 22:53:23 +0000
Message-ID: <384883.patch.bddcbf67c3e7@nixpkgs.nixlore.dev>
In-Reply-To: <384883@nixpkgs.nixlore.dev>
References: <384883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384883/commits/bddcbf67c3e7a82b76792c4b808a235d500fa343
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geant4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index 4c7218cc6788..c2ce7289690b 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -118,8 +118,8 @@ stdenv.mkDerivation rec {
 
   postFixup =
     ''
-      # Don't try to export invalid environment variables.
-      sed -i 's/export G4\([A-Z]*\)DATA/#export G4\1DATA/' "$out"/bin/geant4.sh
+      substituteInPlace "$out"/bin/geant4.sh \
+        --replace-fail "export GEANT4_DATA_DIR" "# export GEANT4_DATA_DIR"
     ''
     + lib.optionalString enableQt ''
       wrapQtAppsHook
