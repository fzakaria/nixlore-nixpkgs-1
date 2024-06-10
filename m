From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] kminion: Added nixosTests to passthru.tests
Date: Mon, 10 Jun 2024 13:15:48 +0000
Message-ID: <318792.patch.f39852844f8a@nixpkgs.nixlore.dev>
In-Reply-To: <318792@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792/commits/f39852844f8a5d3a72a1479ea88b097950348326
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kminion/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 0431ae49ed02..6e87c0cb5cdf 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -1,7 +1,8 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildGoModule
+, nixosTests
 }:
 
 buildGoModule {
@@ -26,7 +27,12 @@ buildGoModule {
     "-X main.builtAt=unknown"
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests = {
+      inherit (nixosTests.prometheus-exporters) kafka;
+    };
+    updateScript = ./update.sh;
+  };
 
   meta = with lib; {
     description = "Feature-rich Prometheus exporter for Apache Kafka written in Go";
