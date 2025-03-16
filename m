From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glance: fix version in footer
Date: Sun, 16 Mar 2025 16:40:18 +0000
Message-ID: <390430.patch.70444d670559@nixpkgs.nixlore.dev>
In-Reply-To: <390430@nixpkgs.nixlore.dev>
References: <390430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390430/commits/70444d67055901304d7214c343ccb2dded727756
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/glance.nix             | 14 +++++++++++++-
 pkgs/by-name/gl/glance/package.nix |  8 +++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/glance.nix b/nixos/tests/glance.nix
index daa3d9a4a816..83cc5fc5bd1d 100644
--- a/nixos/tests/glance.nix
+++ b/nixos/tests/glance.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 
 {
   name = "glance";
@@ -22,7 +22,15 @@
       };
   };
 
+  extraPythonPackages =
+    p: with p; [
+      beautifulsoup4
+      types-beautifulsoup4
+    ];
+
   testScript = ''
+    from bs4 import BeautifulSoup
+
     machine_default.start()
     machine_default.wait_for_unit("glance.service")
     machine_default.wait_for_open_port(8080)
@@ -30,6 +38,10 @@
     machine_custom_port.start()
     machine_custom_port.wait_for_unit("glance.service")
     machine_custom_port.wait_for_open_port(5678)
+
+    soup = BeautifulSoup(machine_default.succeed("curl http://localhost:8080"))
+    expected_version = "${config.nodes.machine_default.services.glance.package.version}"
+    assert any(a.text == expected_version for a in soup.select(".footer a"))
   '';
 
   meta.maintainers = [ lib.maintainers.drupol ];
diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
index 7918696593eb..0b11a83299f0 100644
--- a/pkgs/by-name/gl/glance/package.nix
+++ b/pkgs/by-name/gl/glance/package.nix
@@ -13,12 +13,18 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "glanceapp";
     repo = "glance";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-kQ4XVO6sotsIjIhkECn6FYik3ITYOZcDKyzk3I8JvkU=";
   };
 
   vendorHash = "sha256-lURRHlZoxbuW1SXxrxy2BkMndcEllGFmVCB4pXBad8Q=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/glanceapp/glance/internal/glance.buildVersion=${version}"
+  ];
+
   excludedPackages = [ "scripts/build-and-ship" ];
 
   passthru = {
