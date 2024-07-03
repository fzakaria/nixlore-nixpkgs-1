From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dolphin-emu: switch to git release tags
Date: Wed, 03 Jul 2024 01:04:30 +0000
Message-ID: <324187.patch.f72b199c40ce@nixpkgs.nixlore.dev>
In-Reply-To: <324187@nixpkgs.nixlore.dev>
References: <324187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324187/commits/f72b199c40ce07b00f26d99227a70b64b77acc87
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/dolphin-emu/default.nix             | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
index e2d238459861..d3547266651f 100644
--- a/pkgs/applications/emulators/dolphin-emu/default.nix
+++ b/pkgs/applications/emulators/dolphin-emu/default.nix
@@ -40,11 +40,8 @@
 , xz
 
   # Used in passthru
-, common-updater-scripts
 , dolphin-emu
-, jq
 , testers
-, writeShellScript
 
   # Darwin-only dependencies
 , CoreBluetooth
@@ -63,7 +60,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "dolphin-emu";
     repo = "dolphin";
-    rev = "b92e354389bb7c0bd114a8631b8af110d3cb3a14";
+    rev = "refs/tags/${version}";
     hash = "sha256-8W4KyIj+rhDkWnQogjpzlEJVo3HJenfpWKimSyMGN7c=";
     fetchSubmodules = true;
   };
@@ -164,16 +161,6 @@ stdenv.mkDerivation rec {
       command = "dolphin-emu-nogui --version";
       inherit version;
     };
-
-    updateScript = writeShellScript "dolphin-update-script" ''
-      set -euo pipefail
-      export PATH=${lib.makeBinPath [ curl jq common-updater-scripts ]}
-
-      json="$(curl -s https://dolphin-emu.org/update/latest/beta)"
-      version="$(jq -r '.shortrev' <<< "$json")"
-      rev="$(jq -r '.hash' <<< "$json")"
-      update-source-version dolphin-emu "$version" --rev="$rev"
-    '';
   };
 
   meta = with lib; {
