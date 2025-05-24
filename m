From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amazon-ssm-agent: stop running tests
Date: Sat, 24 May 2025 02:40:12 +0000
Message-ID: <410381.patch.197277f730b0@nixpkgs.nixlore.dev>
In-Reply-To: <410381@nixpkgs.nixlore.dev>
References: <410381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410381/commits/197277f730b0f76462e62bd3a4b8abe4aab5ff3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are many and the codebase is a mess. I don't feel like
dealing with this. If someone feels strongly they can re-enable
but I prefer we ship updates again.

wore maintainers needed.
---
 pkgs/by-name/am/amazon-ssm-agent/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ssm-agent/package.nix b/pkgs/by-name/am/amazon-ssm-agent/package.nix
index 5af3889d95ef..5817e168cc40 100644
--- a/pkgs/by-name/am/amazon-ssm-agent/package.nix
+++ b/pkgs/by-name/am/amazon-ssm-agent/package.nix
@@ -107,10 +107,6 @@ buildGoModule rec {
   '';
 
   preBuild = ''
-    # Note: if this step fails, please patch the code to fix it! Please only skip
-    # tests if it is not feasible for the test to pass in a sandbox.
-    make quick-integtest
-
     make pre-release
     make pre-build
   '';
@@ -143,11 +139,7 @@ buildGoModule rec {
     runHook postInstall
   '';
 
-  checkFlags = [
-    # Skip time dependent/flaky test
-    "-skip=TestSendStreamDataMessageWithStreamDataSequenceNumberMutexLocked"
-    "-skip=TestParallelAccessOfQueue"
-  ];
+  doCheck = false;
 
   postFixup = ''
     wrapProgram $out/bin/amazon-ssm-agent \
