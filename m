From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prometheus-sabnzbd-exporter: format with nixfmt-rfc-style
Date: Fri, 22 Nov 2024 16:53:58 +0000
Message-ID: <358191.patch.9bd6a6b49710@nixpkgs.nixlore.dev>
In-Reply-To: <358191@nixpkgs.nixlore.dev>
References: <358191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358191/commits/9bd6a6b497107081907ec2e4ef6c8cbf20d0740c
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/sabnzbd-exporter.nix   | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
index 76d25734df93..05034b4b3327 100644
--- a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
@@ -1,4 +1,9 @@
-{ lib, fetchFromGitHub, python3Packages, nixosTests }:
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nixosTests,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "sabnzbd_exporter";
@@ -13,7 +18,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-BLqG2I7D/bqRj6+/LUKOimmTRTH/kRdukkGdOJT3+PA=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ prometheus-client requests ];
+  propagatedBuildInputs = with python3Packages; [
+    prometheus-client
+    requests
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -27,7 +35,9 @@ python3Packages.buildPythonApplication rec {
     runHook postInstall
   '';
 
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) sabnzbd; };
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) sabnzbd;
+  };
 
   meta = with lib; {
     description = "Prometheus exporter for sabnzbd";
