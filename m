From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-dcgm-exporter: 3.2.5-3.1.7 -> 3.3.0-3.2.0
Date: Mon, 18 Dec 2023 00:23:14 +0000
Message-ID: <275098.patch.781a0d8c00d2@nixpkgs.nixlore.dev>
In-Reply-To: <275098@nixpkgs.nixlore.dev>
References: <275098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275098/commits/781a0d8c00d2cf825a8fa2aee4417fb2b584a98f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/monitoring/prometheus/dcgm-exporter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
index c995d4036ae0..fe3a5681d438 100644
--- a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
@@ -10,13 +10,13 @@ buildGoModule rec {
 
   # The first portion of this version string corresponds to a compatible DCGM
   # version.
-  version = "3.2.5-3.1.7"; # N.B: If you change this, update dcgm as well to the matching version.
+  version = "3.3.0-3.2.0"; # N.B: If you change this, update dcgm as well to the matching version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-+Hviq+iu1LBcy2VwmCX5xOq1I/zevfydesVlrVorGOI=";
+    hash = "sha256-2Hqwtrep8b86WEC43vfDvKhg9A/hH2VruFp3jy6HNSk=";
   };
 
   # Upgrade to go 1.17 during the vendoring FOD build because it fails otherwise.
@@ -45,7 +45,7 @@ buildGoModule rec {
     cp vendor/go.mod go.mod
   '';
 
-  vendorHash = "sha256-Fjvx15e/psxoqoS6c6GhiQfe7g2aI40EmPR26xLhrzg=";
+  vendorHash = "sha256-cW0HtigsglUixO32lPe30G7x3k5zXvmDYLhUD/B9Xxg=";
 
   nativeBuildInputs = [
     cudaPackages.autoAddOpenGLRunpathHook
