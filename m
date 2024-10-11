From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: fix checkPhase on sandboxed Darwin
Date: Fri, 11 Oct 2024 21:56:38 +0000
Message-ID: <348001.patch.3475ee5fc581@nixpkgs.nixlore.dev>
In-Reply-To: <348001@nixpkgs.nixlore.dev>
References: <348001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348001/commits/3475ee5fc58182911fcee39023486c10e2a6c00f
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require local network access:
https://gist.github.com/al3xtjames/70f98cf6863a7f7d66a85cc6992da9ab
---
 .../version-management/git-lfs/default.nix         | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 8021e165e6c6..4825c2a2f169 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -33,10 +33,24 @@ buildGoModule rec {
 
   nativeCheckInputs = [ git ];
 
+  __darwinAllowLocalNetworking = true;
+
   preCheck = ''
     unset subPackages
   '';
 
+  checkFlags = let
+    # Skip tests that require network access
+    skippedTests = [
+      "TestCertFromSSLCAInfoConfig"
+      "TestCertFromSSLCAInfoEnv"
+      "TestCertFromSSLCAInfoEnvWithSchannelBackend"
+      "TestCertFromSSLCAPathConfig"
+      "TestCertFromSSLCAPathEnv"
+    ];
+  in lib.optionals stdenv.hostPlatform.isDarwin
+  [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   postInstall = ''
     installManPage man/man*/*
   '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
