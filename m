From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.clustershell: install shell completion files
Date: Tue, 28 Jan 2025 18:05:48 +0000
Message-ID: <377601.patch.5e917e00326e@nixpkgs.nixlore.dev>
In-Reply-To: <377601@nixpkgs.nixlore.dev>
References: <377601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377601/commits/5e917e00326e56f7aeef06778a569816d6cf6714
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Available since version 1.9.3.
---
 pkgs/development/python-modules/clustershell/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
index fdc555498aab..3c72369dcd44 100644
--- a/pkgs/development/python-modules/clustershell/default.nix
+++ b/pkgs/development/python-modules/clustershell/default.nix
@@ -8,6 +8,7 @@
   pyyaml,
   openssh,
   unittestCheckHook,
+  installShellFiles,
   bc,
   hostname,
   bash,
@@ -51,6 +52,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pyyaml ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   nativeCheckInputs = [
     bc
     hostname
@@ -80,6 +83,10 @@ buildPythonPackage rec {
     rm tests/TreeGatewayTest.py
   '';
 
+  postInstall = ''
+    installShellCompletion --bash bash_completion.d/*
+  '';
+
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Scalable Python framework for cluster administration";
