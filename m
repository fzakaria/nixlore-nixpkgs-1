From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kicadAddons.kikit, kicadAddons.kikit-library: add pname
Date: Wed, 27 Nov 2024 21:58:12 +0000
Message-ID: <359681.patch.1357159334fd@nixpkgs.nixlore.dev>
In-Reply-To: <359681@nixpkgs.nixlore.dev>
References: <359681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359681/commits/1357159334fd71c8642f2eda677490d979405acf
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/kicad/addons/kikit.nix        | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/addons/kikit.nix b/pkgs/applications/science/electronics/kicad/addons/kikit.nix
index b6d3cf3e7205..39d8b1b69a5c 100644
--- a/pkgs/applications/science/electronics/kicad/addons/kikit.nix
+++ b/pkgs/applications/science/electronics/kicad/addons/kikit.nix
@@ -1,11 +1,12 @@
 # For building the multiple addons that are in the kikit repo.
-{ stdenv
-, bc
-, kikit
-, zip
-, python3
-, addonName
-, addonPath
+{
+  stdenv,
+  bc,
+  kikit,
+  zip,
+  python3,
+  addonName,
+  addonPath,
 }:
 let
   # This python is only used when building the package, it's not the python
@@ -30,10 +31,15 @@ let
   targetSpec = targetSpecs.${addonName};
 in
 stdenv.mkDerivation {
+  pname = addonName;
   name = "kicadaddon-${addonName}";
   inherit (kikit-module) src version;
 
-  nativeBuildInputs = [ python bc zip ];
+  nativeBuildInputs = [
+    python
+    bc
+    zip
+  ];
   propagatedBuildInputs = [ kikit-module ];
 
   buildPhase = ''
