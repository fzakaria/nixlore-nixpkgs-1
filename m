From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.skytemple-ssb-emulator: 1.8.1 -> 1.8.2
Date: Wed, 05 Mar 2025 17:29:12 +0000
Message-ID: <387344.patch.de7370ac609d@nixpkgs.nixlore.dev>
In-Reply-To: <387344@nixpkgs.nixlore.dev>
References: <387344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387344/commits/de7370ac609dbc04251509ab40f4ccb965f4a057
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SkyTemple/skytemple-ssb-emulator/compare/refs/tags/1.8.1...1.8.2
---
 .../skytemple-ssb-emulator/default.nix           | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix b/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
index b931b00550b4..fdf959f56837 100644
--- a/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
+++ b/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
@@ -29,29 +29,19 @@
 }:
 buildPythonPackage rec {
   pname = "skytemple-ssb-emulator";
-  version = "1.8.1";
+  version = "1.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SkyTemple";
     repo = "skytemple-ssb-emulator";
     tag = version;
-    hash = "sha256-WDTSW0Vg0oL9+2J5/nIx6sd/ZWqsiDu1trpzuXNw0Kg=";
+    hash = "sha256-zmLEvE96gkElTggcRG9fZDrJPLOXeNuSk49zXQAB69Y=";
   };
 
-  # Otherwise, fails with:
-  # [-Wimplicit-function-declaration] and [-Wint-conversion] errors
-  # https://github.com/SkyTemple/desmume-rs/pull/38
-  postPatch = ''
-    substituteInPlace "$cargoDepsCopy"/desmume-sys-*/build.rs \
-      --replace-fail \
-        '.arg("-Dbuildtype=release")' \
-        '.arg("-Dbuildtype=release").arg("-Dc_std=gnu11").arg("-Dcpp_std=gnu++14")'
-  '';
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src pname;
-    hash = "sha256-Fgc0gFzDrdcV73HU39cqyw74nln4EKHokz86V8k8TAI=";
+    hash = "sha256-MSPqQmC70pq+sEM8zJrrFiz32dorOJxr2G/y2H4EUQI=";
   };
 
   build-system = [
