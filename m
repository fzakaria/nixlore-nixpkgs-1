From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cosmic-launcher: add updateScript
Date: Tue, 25 Feb 2025 22:42:50 +0000
Message-ID: <385113.patch.fa5b9d97497b@nixpkgs.nixlore.dev>
In-Reply-To: <385113@nixpkgs.nixlore.dev>
References: <385113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385113/commits/fa5b9d97497bf8975cb89fb262f1fbc89ecfac03
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-launcher/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index ab319d7ba3f7..308933e7f164 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   just,
   libcosmicAppHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -44,6 +45,15 @@ rustPlatform.buildRustPackage rec {
 
   env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" = "--cfg tokio_unstable";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "unstable"
+      "--version-regex"
+      "epoch-(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/pop-os/cosmic-launcher";
     description = "Launcher for the COSMIC Desktop Environment";
