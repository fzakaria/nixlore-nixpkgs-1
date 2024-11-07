From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-klipper-exporter: 0.11.2 -> 0.12.0
Date: Thu, 07 Nov 2024 03:31:59 +0000
Message-ID: <354132.patch.5adfde47ad07@nixpkgs.nixlore.dev>
In-Reply-To: <354132@nixpkgs.nixlore.dev>
References: <354132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354132/commits/5adfde47ad0706f4ed9a514342680159433f2311
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-klipper-exporter/package.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
index 4b8d9c16c9ec..db41ced6fd45 100644
--- a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
@@ -2,26 +2,30 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   nixosTests,
 }:
 
 buildGoModule rec {
   pname = "prometheus-klipper-exporter";
-  version = "0.11.2";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "scross01";
     repo = "prometheus-klipper-exporter";
     rev = "v${version}";
-    sha256 = "sha256-ow7bzgaY4pYccslITlkNBKfZBJv9uwPk25I1Y3bnjbU=";
+    sha256 = "sha256-OlNUBdCizMOSb7WEtu00LaHYSXLSPlISVJD/0rHujnY=";
   };
 
   vendorHash = "sha256-0nbLHZ2WMLMK0zKZuUYz355K01Xspn9svmlFCtQjed0=";
 
   doCheck = true;
 
-  passthru.tests = {
-    inherit (nixosTests.prometheus-exporters) process;
+  passthru = {
+    tests = {
+      inherit (nixosTests.prometheus-exporters) process;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
