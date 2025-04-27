From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns: use generic python param for withProviders
Date: Sun, 27 Apr 2025 14:50:06 +0000
Message-ID: <402307.patch.b2b3f585534c@nixpkgs.nixlore.dev>
In-Reply-To: <402307@nixpkgs.nixlore.dev>
References: <402307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402307/commits/b2b3f585534c1492a9d75bee149763f694d0672d
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #398191
---
 pkgs/tools/networking/octodns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
index 935b9e884057..e511070a4b79 100644
--- a/pkgs/tools/networking/octodns/default.nix
+++ b/pkgs/tools/networking/octodns/default.nix
@@ -8,7 +8,7 @@
   natsort,
   pytestCheckHook,
   python-dateutil,
-  python3,
+  python,
   pythonOlder,
   pyyaml,
   runCommand,
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   passthru.withProviders =
     ps:
     let
-      pyEnv = python3.withPackages ps;
+      pyEnv = python.withPackages ps;
     in
     runCommand "octodns-with-providers" { } ''
       mkdir -p $out/bin
