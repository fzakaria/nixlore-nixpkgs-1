From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] immich-machine-learning: add passthru.tests
Date: Sat, 28 Sep 2024 23:04:28 +0000
Message-ID: <345200.patch.a394d78f618b@nixpkgs.nixlore.dev>
In-Reply-To: <345200@nixpkgs.nixlore.dev>
References: <345200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345200/commits/a394d78f618b740e11e0f61ceaafd814560a3a44
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 603c37886cf1..1a7255dd91ff 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   immich,
   python3,
+  nixosTests,
 }:
 let
   python = python3.override {
@@ -96,6 +97,10 @@ python.pkgs.buildPythonApplication rec {
         --log-config-json $out/share/immich/log_conf.json"
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) immich;
+  };
+
   meta = {
     description = "Self-hosted photo and video backup solution (machine learning component)";
     homepage = "https://immich.app/";
