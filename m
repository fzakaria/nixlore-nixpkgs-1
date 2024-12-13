From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins-job-builder: add passthru.tests
Date: Fri, 13 Dec 2024 15:20:42 +0000
Message-ID: <364949.patch.8370e6ee7c1e@nixpkgs.nixlore.dev>
In-Reply-To: <364949@nixpkgs.nixlore.dev>
References: <364949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364949/commits/8370e6ee7c1e4c83d47790aff8e46018feac9e2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb3449bd17db599056af6cf975edebd8730f3a49)
---
 .../development/python-modules/jenkins-job-builder/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 479abaffd66f..3f9d0187105d 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -14,6 +14,7 @@
   fetchpatch,
   testtools,
   pytest-mock,
+  nixosTests,
 }:
 
 buildPythonPackage rec {
@@ -54,6 +55,8 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
+  passthru.tests = { inherit (nixosTests) jenkins; };
+
   meta = {
     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
     mainProgram = "jenkins-jobs";
