From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] prometheus-dcgm-exporter: 3.2.5-3.1.7 -> 3.3.5-3.4.0
Date: Thu, 29 Feb 2024 23:20:32 +0000
Message-ID: <292459.patch.d1e7e92949ad@nixpkgs.nixlore.dev>
In-Reply-To: <292459@nixpkgs.nixlore.dev>
References: <292459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292459/commits/d1e7e92949ad9f0eb7f2756bb08c392366d200a1
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes to go.mod are no longer needed because the package upgraded to
go 1.21.
---
 .../prometheus/dcgm-exporter/default.nix      | 23 +++----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
index c995d4036ae0..a2e5d052290f 100644
--- a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
@@ -3,31 +3,19 @@
 , fetchFromGitHub
 , cudaPackages
 , dcgm
-, linuxPackages
 }:
 buildGoModule rec {
   pname = "dcgm-exporter";
 
   # The first portion of this version string corresponds to a compatible DCGM
   # version.
-  version = "3.2.5-3.1.7"; # N.B: If you change this, update dcgm as well to the matching version.
+  version = "3.3.5-3.4.0"; # N.B: If you change this, update dcgm as well to the matching version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-+Hviq+iu1LBcy2VwmCX5xOq1I/zevfydesVlrVorGOI=";
-  };
-
-  # Upgrade to go 1.17 during the vendoring FOD build because it fails otherwise.
-  overrideModAttrs = _: {
-    preBuild = ''
-      substituteInPlace go.mod --replace 'go 1.16' 'go 1.17'
-      go mod tidy
-    '';
-    postInstall = ''
-      cp go.mod "$out/go.mod"
-    '';
+    hash = "sha256-IOVPEK+9ogBZJYns2pTyJwHUBMN8JqG1THTJPvpCwdo=";
   };
 
   CGO_LDFLAGS = "-ldcgm";
@@ -40,12 +28,7 @@ buildGoModule rec {
   # symbols are available on startup.
   hardeningDisable = [ "bindnow" ];
 
-  # Copy the modified go.mod we got from the vendoring process.
-  preBuild = ''
-    cp vendor/go.mod go.mod
-  '';
-
-  vendorHash = "sha256-Fjvx15e/psxoqoS6c6GhiQfe7g2aI40EmPR26xLhrzg=";
+  vendorHash = "sha256-urKa0O8QZnM8cWjPcGVhoAWhx6fCdMmhRX0JOriRaig=";
 
   nativeBuildInputs = [
     cudaPackages.autoAddOpenGLRunpathHook
