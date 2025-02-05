From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailmanPackages.hyperkitty: fix build with mistune >= 3.1
Date: Wed, 05 Feb 2025 11:43:34 +0000
Message-ID: <379578.patch.ec7aab2f47cc@nixpkgs.nixlore.dev>
In-Reply-To: <379578@nixpkgs.nixlore.dev>
References: <379578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379578/commits/ec7aab2f47cc2fcacd8461eaec77a8d0d87997c0
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: Ica80338d048846aa95ed0cfa9b6f1b13c48f7888
---
 pkgs/servers/mail/mailman/hyperkitty.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
index 05d265ba0284..fce4814ba8d4 100644
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ b/pkgs/servers/mail/mailman/hyperkitty.nix
@@ -2,6 +2,7 @@
 , python3
 , fetchurl
 , nixosTests
+, fetchpatch
 }:
 
 with python3.pkgs;
@@ -18,6 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-3rWCk37FvJ6pwdXYa/t2pNpCm2Dh/qb9aWTnxmfPFh0=";
   };
 
+  patches = [
+    # Fix test with mistune >= 3.1
+    (fetchpatch {
+      url = "https://gitlab.com/mailman/hyperkitty/-/commit/2d69f420c603356a639a6b6243e1059a0089b7eb.patch";
+      hash = "sha256-zo+dK8DFMkHlMrOVSUtelhAq+cxJE4gLG00LvuAlWKA=";
+    })
+  ];
+
   build-system = [
     pdm-backend
   ];
