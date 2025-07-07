From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {hdr10plus,wezterm}: don't inherit useFetchCargoVendor
Date: Mon, 07 Jul 2025 14:40:46 +0000
Message-ID: <423228.patch.ff4d47b4bf2d@nixpkgs.nixlore.dev>
In-Reply-To: <423228@nixpkgs.nixlore.dev>
References: <423228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423228/commits/ff4d47b4bf2dd49765fce082c8fce8565df0a19b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90f01acc6c78709c8fbe62ac8169f9e21cfda124)
---
 pkgs/by-name/hd/hdr10plus/package.nix | 7 +------
 pkgs/by-name/we/wezterm/headless.nix  | 1 -
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
index 675e5247256b..c17c963e3097 100644
--- a/pkgs/by-name/hd/hdr10plus/package.nix
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -23,12 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "dev"
   ];
 
-  inherit (hdr10plus_tool)
-    src
-    useFetchCargoVendor
-    cargoDeps
-    cargoHash
-    ;
+  inherit (hdr10plus_tool) src cargoDeps cargoHash;
 
   nativeBuildInputs = [ cargo-c ];
   buildInputs = [ fontconfig ];
diff --git a/pkgs/by-name/we/wezterm/headless.nix b/pkgs/by-name/we/wezterm/headless.nix
index dd2a4a0b8c03..96d0f6fcaf46 100644
--- a/pkgs/by-name/we/wezterm/headless.nix
+++ b/pkgs/by-name/we/wezterm/headless.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage {
     src
     postPatch
     cargoHash
-    useFetchCargoVendor
     meta
     ;
 
