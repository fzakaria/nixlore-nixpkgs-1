From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] criticality-score: 1.0.8 -> 2.0.4
Date: Tue, 31 Dec 2024 16:22:37 +0000
Message-ID: <369711.patch.e6179050ae7f@nixpkgs.nixlore.dev>
In-Reply-To: <369711@nixpkgs.nixlore.dev>
References: <369711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369711/commits/e6179050ae7ff461a2ebf1c1f74f0921654a57a6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ossf/criticality_score/compare/v1.0.8...v2.0.4

Changelog: https://github.com/ossf/criticality_score/releases/tag/v2.0.4
---
 pkgs/by-name/cr/criticality-score/package.nix | 57 +++++++++++++------
 1 file changed, 39 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cr/criticality-score/package.nix b/pkgs/by-name/cr/criticality-score/package.nix
index c9b79acc2e2e..bec3173c5059 100644
--- a/pkgs/by-name/cr/criticality-score/package.nix
+++ b/pkgs/by-name/cr/criticality-score/package.nix
@@ -1,33 +1,54 @@
 {
   lib,
-  python3Packages,
-  fetchPypi,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
-  pname = "criticality_score";
-  version = "1.0.8";
+buildGoModule rec {
+  pname = "criticality-score";
+  version = "2.0.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5XkVT0blnLG158a01jDfQl1Rx9U1LMsqaMjTdN7Q4QQ=";
+  src = fetchFromGitHub {
+    owner = "ossf";
+    repo = "criticality_score";
+    tag = "v${version}";
+    hash = "sha256-p2ZXNpPFwIKPWDKCdEUZQvt/hvLQS9xjZaaquNTaUB0=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
-    pygithub
-    python-gitlab
+  proxyVendor = true;
+
+  vendorHash = "sha256-mKCwyAE/fI9ateKcrTLDAdULbT6pUpV0cMZ0X5bqT1M=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.tag}"
+    "-X=main.date=1970-01-01T00:00:00Z"
   ];
 
-  doCheck = false;
+  subPackages = [
+    "cmd/collect_signals"
+    "cmd/criticality_score"
+    "cmd/csv_transfer"
+    "cmd/enumerate_github"
+    "cmd/scorer"
+  ];
 
-  pythonImportsCheck = [ "criticality_score" ];
+  doInstallCheck = true;
 
-  meta = with lib; {
-    description = "Python tool for computing the Open Source Project Criticality Score";
-    mainProgram = "criticality_score";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "Gives criticality score for an open source project";
     homepage = "https://github.com/ossf/criticality_score";
     changelog = "https://github.com/ossf/criticality_score/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ wamserma ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wamserma ];
+    mainProgram = "criticality_score";
   };
 }
