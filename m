From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waypipe: provide update script
Date: Wed, 23 Apr 2025 13:07:32 +0000
Message-ID: <401115.patch.4fe61874741c@nixpkgs.nixlore.dev>
In-Reply-To: <401115@nixpkgs.nixlore.dev>
References: <401115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401115/commits/4fe61874741cf97d8304166a8644eaebe0e94e4c
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypipe/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index 3fe1067aa369..d163798486f6 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -19,6 +19,7 @@
   autoPatchelfHook,
   wayland-scanner,
   rust-bindgen,
+  nix-update-script,
 }:
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "waypipe";
@@ -69,6 +70,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     vulkan-loader
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Network proxy for Wayland clients (applications)";
     longDescription = ''
