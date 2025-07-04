From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] {hdr10plus,wezterm}: don't inherit useFetchCargoVendor
Date: Fri, 04 Jul 2025 14:09:34 +0000
Message-ID: <422427.patch.90f01acc6c78@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/90f01acc6c78709c8fbe62ac8169f9e21cfda124
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
