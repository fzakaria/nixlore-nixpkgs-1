From: "purrpurrn" <142632643+purrpurrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfreeze: 0-unstable-2024-05-23 -> 0-unstable-2024-09-20
Date: Sat, 21 Sep 2024 14:55:12 +0000
Message-ID: <343515.patch.71282d3d22ef@nixpkgs.nixlore.dev>
In-Reply-To: <343515@nixpkgs.nixlore.dev>
References: <343515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343515/commits/71282d3d22efb85c8971ac8ccc072b18700e3f27
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayfreeze/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
index bd497113d838..0f0997888d58 100644
--- a/pkgs/by-name/wa/wayfreeze/package.nix
+++ b/pkgs/by-name/wa/wayfreeze/package.nix
@@ -2,20 +2,23 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  libxkbcommon
+  libxkbcommon,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
   pname = "wayfreeze";
-  version = "0-unstable-2024-05-23";
+  version = "0-unstable-2024-09-20";
 
   src = fetchFromGitHub {
     owner = "Jappie3";
     repo = "wayfreeze";
-    rev = "069dea0b832bd5b7a7872a57bd53f51cd377f206";
-    hash = "sha256-3btFzZbkHT6kBBA3M7OwFsD710VpMiHSXIpHmvCD/es=";
+    rev = "dcbe2690ce41a286ef1eed54747bac47cee6dc2c";
+    hash = "sha256-XlZSVN/kTSA5X/kTpD/Hr5YBXdfh8gJPq5Da4tL0Gpk=";
   };
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   cargoHash = "sha256-3OjZhWAgfmMZ0OGeRawk3KZpPqz1QCVkwsyGM+E7o88=";
 
   buildInputs = [
