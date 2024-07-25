From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiosmtpd: add some key reverse-dependencies to passthru.tests
Date: Thu, 25 Jul 2024 18:18:40 +0000
Message-ID: <329966.patch.9352cc44be78@nixpkgs.nixlore.dev>
In-Reply-To: <329966@nixpkgs.nixlore.dev>
References: <329966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329966/commits/9352cc44be78d2932d45b5e2290421a279d930f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7342b2ae4d72ef1f75a1c20050f5aeafe484ca98)
---
 pkgs/development/python-modules/aiosmtpd/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/aiosmtpd/default.nix b/pkgs/development/python-modules/aiosmtpd/default.nix
index dfecf0b966af..ff9cb38cd6ba 100644
--- a/pkgs/development/python-modules/aiosmtpd/default.nix
+++ b/pkgs/development/python-modules/aiosmtpd/default.nix
@@ -9,6 +9,10 @@
   pythonOlder,
   setuptools,
   typing-extensions,
+
+  # for passthru.tests
+  django,
+  aiosmtplib,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +53,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "aiosmtpd" ];
 
+  passthru.tests = {
+    inherit django aiosmtplib;
+  };
+
   meta = with lib; {
     description = "Asyncio based SMTP server";
     mainProgram = "aiosmtpd";
