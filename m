From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] plan-exporter: add update script
Date: Sat, 05 Apr 2025 08:29:52 +0000
Message-ID: <396255.patch.8f60574d4774@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/8f60574d4774ac1bdee3c70767024b96ecdda411
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plan-exporter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pl/plan-exporter/package.nix b/pkgs/by-name/pl/plan-exporter/package.nix
index 936ef9107dd8..21cc7e91d467 100644
--- a/pkgs/by-name/pl/plan-exporter/package.nix
+++ b/pkgs/by-name/pl/plan-exporter/package.nix
@@ -2,18 +2,25 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  nix-update-script,
 }:
 buildGoModule rec {
   pname = "plan-exporter";
   version = "0.0.6";
+
   src = fetchFromGitHub {
     owner = "agneum";
     repo = "plan-exporter";
     tag = "v${version}";
     hash = "sha256-Csp57wmkDA8b05hmKbk1+bGtORFgNls7I01A0irTKao=";
   };
+
   vendorHash = null;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Query plan exporter for psql";
     homepage = "https://github.com/agneum/plan-exporter";
