From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.asusrouter: 1.21.3 -> 1.21.4
Date: Fri, 11 Dec 2026 15:52:17 +0000
Message-ID: <600860.patch.0d6600b838f1@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/0d6600b838f1126e47dfbcb1c10fbb9e43a031b5
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Vaskivskyi/asusrouter/compare/1.21.3...1.21.4

Changelog: https://github.com/Vaskivskyi/asusrouter/releases/tag/1.21.4
---
 pkgs/development/python-modules/asusrouter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asusrouter/default.nix b/pkgs/development/python-modules/asusrouter/default.nix
index 1cec31b85dad..d2cf6aaa48e1 100644
--- a/pkgs/development/python-modules/asusrouter/default.nix
+++ b/pkgs/development/python-modules/asusrouter/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "asusrouter";
-  version = "1.21.3";
+  version = "1.21.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Vaskivskyi";
     repo = "asusrouter";
     tag = version;
-    hash = "sha256-7OmuJ3VKBdg5hK8RAkA8DQGd4L+g9S17VT0B5JhNaSA=";
+    hash = "sha256-FEyIbPNHS56KxUhgvSO6FjB+5i/xmak84QaUXeHVDjk=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==80.9.0" "setuptools"
+      --replace-fail "setuptools==84.2.1" "setuptools"
   '';
 
   build-system = [ setuptools ];
