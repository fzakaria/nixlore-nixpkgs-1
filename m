From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] portmod: 2.9.2 -> 2.9.2
Date: Tue, 03 Nov 2026 12:06:44 +0000
Message-ID: <582660.patch.82b0728011ff@nixpkgs.nixlore.dev>
In-Reply-To: <582660@nixpkgs.nixlore.dev>
References: <582660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582660/commits/82b0728011ffc064615019c3f03581ffd586a358
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently the revision pinned previously should have actually been
2.9.2-unstable, since 2.9.2 was only officially tagged recently
---
 pkgs/by-name/po/portmod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 3ebec998ab4d..35e455eb0137 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -18,15 +18,15 @@ let
   src = fetchFromGitLab {
     owner = "portmod";
     repo = "Portmod";
-    rev = "aa454a8ed943758a2f73efa82766d5f627bb3ccd"; # Release 2.9.2 has no upstream tag
-    hash = "sha256-bnCyjHy3I5ETnfvkTGPEwVD5LtrvavU9AisFvQ942l8=";
+    tag = "v${version}";
+    hash = "sha256-/cO+NrGJwHj0S6Ubo8uXaIx/Qw+6V71mhLPLYIcscZI=";
   };
 
   portmod-rust = rustPlatform.buildRustPackage {
     inherit src version;
     pname = "portmod-rust";
 
-    cargoHash = "sha256-KVs1LqwsfWaQb91mhlyKMAh0uDEDDAJHsUSLMIfJq18=";
+    cargoHash = "sha256-WT1jn0j47SgCorrR5Rak16nkqF56YuYpLYW2/xZkNfk=";
 
     nativeBuildInputs = [
       python3Packages.python
