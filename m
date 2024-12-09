From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.jenkins-job-builder: add passthru.tests
Date: Mon, 09 Dec 2024 11:09:56 +0000
Message-ID: <363535.patch.f56dd5eaa18d@nixpkgs.nixlore.dev>
In-Reply-To: <363535@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535/commits/f56dd5eaa18d35015f60cf05b5e15fc659878bd3
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jenkins-job-builder/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 833571d1e034..c4276bce1b72 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -15,6 +15,7 @@
   fetchpatch,
   testtools,
   pytest-mock,
+  nixosTests,
 }:
 
 buildPythonPackage rec {
@@ -56,6 +57,8 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
+  passthru.tests = { inherit (nixosTests) jenkins; };
+
   meta = {
     description = "Jenkins Job Builder is a system for configuring Jenkins jobs using simple YAML files stored in Git";
     mainProgram = "jenkins-jobs";
