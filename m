From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] godot_4-mono: fix build on aarch64
Date: Tue, 12 Nov 2024 01:54:27 +0000
Message-ID: <355322.patch.384f19669626@nixpkgs.nixlore.dev>
In-Reply-To: <355322@nixpkgs.nixlore.dev>
References: <355322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355322/commits/384f1966962642a6fb88fdc4ca981f69e8aafebb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godot_4/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
index 64267cd63218..d48b0b0a6d09 100644
--- a/pkgs/by-name/go/godot_4/package.nix
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -56,6 +56,8 @@ let
 
   suffix = if withMono then "-mono" else "";
 
+  arch = stdenv.hostPlatform.linuxArch;
+
   attrs = rec {
     pname = "godot4${suffix}";
     version = "4.3-stable";
@@ -149,9 +151,9 @@ let
     postBuild = lib.optionalString withMono ''
       echo "Generating Glue"
       if [[ ${withPrecision} == *double* ]]; then
-          bin/godot.${withPlatform}.${withTarget}.${withPrecision}.x86_64.mono --headless --generate-mono-glue modules/mono/glue
+          bin/godot.${withPlatform}.${withTarget}.${withPrecision}.${arch}.mono --headless --generate-mono-glue modules/mono/glue
       else
-          bin/godot.${withPlatform}.${withTarget}.x86_64.mono --headless --generate-mono-glue modules/mono/glue
+          bin/godot.${withPlatform}.${withTarget}.${arch}.mono --headless --generate-mono-glue modules/mono/glue
       fi
       echo "Building C#/.NET Assemblies"
       python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin --precision=${withPrecision}
