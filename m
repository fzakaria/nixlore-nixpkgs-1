From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ouch: disable unrar by default
Date: Wed, 11 Jun 2025 06:54:14 +0000
Message-ID: <415776.patch.5a3103203237@nixpkgs.nixlore.dev>
In-Reply-To: <415776@nixpkgs.nixlore.dev>
References: <415776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415776/commits/5a31032032370d9042a06ada4d3c2782bb74cc6b
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
index 539f64907e9b..f3574b3d23a1 100644
--- a/pkgs/by-name/ou/ouch/package.nix
+++ b/pkgs/by-name/ou/ouch/package.nix
@@ -10,6 +10,10 @@
   git,
   zlib,
   zstd,
+
+  # RAR code is under non-free unRAR license
+  # see the meta.license section below for more details
+  enableUnfree ? false,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -44,7 +48,17 @@ rustPlatform.buildRustPackage rec {
     zstd
   ];
 
-  buildFeatures = [ "zstd/pkg-config" ];
+  buildNoDefaultFeatures = true;
+  buildFeatures =
+    [
+      "use_zlib"
+      "use_zstd_thin"
+      # "bzip3" will be optional in the next version
+      "zstd/pkg-config"
+    ]
+    ++ lib.optionals enableUnfree [
+      "unrar"
+    ];
 
   postInstall = ''
     installManPage artifacts/*.1
@@ -57,7 +71,7 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line utility for easily compressing and decompressing files and directories";
     homepage = "https://github.com/ouch-org/ouch";
     changelog = "https://github.com/ouch-org/ouch/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [ mit ] ++ lib.optionals enableUnfree [ unfreeRedistributable ];
     maintainers = with lib.maintainers; [
       figsoda
       psibi
