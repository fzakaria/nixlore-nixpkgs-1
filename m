From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mixxc: use `wrapGAppsHook4`
Date: Sat, 20 Apr 2024 09:03:45 +0000
Message-ID: <305497.patch.1313393fe54a@nixpkgs.nixlore.dev>
In-Reply-To: <305497@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497/commits/1313393fe54a1be418893c0943b33e39a276f748
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes icons not showing up properly
---
 pkgs/by-name/mi/mixxc/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
index 32c8821dddbc..2b2578c78e2a 100644
--- a/pkgs/by-name/mi/mixxc/package.nix
+++ b/pkgs/by-name/mi/mixxc/package.nix
@@ -6,6 +6,7 @@
   libpulseaudio,
   gtk4-layer-shell,
   gtk4,
+  wrapGAppsHook4,
   libxcb,
   installShellFiles,
   enableWayland ? true,
@@ -32,7 +33,7 @@ rustPlatform.buildRustPackage rec {
 
   outputs = ["out" "man"];
 
-  nativeBuildInputs = [pkg-config installShellFiles];
+  nativeBuildInputs = [pkg-config installShellFiles wrapGAppsHook4];
   buildInputs = with lib;
     [libpulseaudio gtk4]
     ++ optionals enableWayland [gtk4-layer-shell]
