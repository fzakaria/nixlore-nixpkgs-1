From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmarc-metrics-exporter: pin to python 3.12
Date: Wed, 25 Jun 2025 00:34:04 +0000
Message-ID: <419735.patch.35124e479faa@nixpkgs.nixlore.dev>
In-Reply-To: <419735@nixpkgs.nixlore.dev>
References: <419735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419735/commits/35124e479faaffdaedb5c4a4f1b1c0fb71ffd21f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The transitive dependency more-itertools is disabled on 3.13, because all
its tests are failing.
---
 pkgs/by-name/dm/dmarc-metrics-exporter/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix b/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix
index 369dd3548d36..106f398c06b0 100644
--- a/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix
+++ b/pkgs/by-name/dm/dmarc-metrics-exporter/package.nix
@@ -1,10 +1,15 @@
 {
   lib,
   stdenv,
-  python3,
+  python312,
   fetchFromGitHub,
 }:
 
+let
+  # more-itertools unsupported on 3.13
+  python3 = python312;
+in
+
 python3.pkgs.buildPythonApplication rec {
   pname = "dmarc-metrics-exporter";
   version = "1.2.0";
