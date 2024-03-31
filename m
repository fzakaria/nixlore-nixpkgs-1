From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3.pkgs.waitress-django: Use lib.fileset
Date: Sun, 31 Mar 2024 07:00:38 +0000
Message-ID: <300428.patch.b8c4fa571095@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428/commits/b8c4fa5710950aacc1a8c86cec1bd0d7246a254d
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents unnecessary rebuilds when the default.nix is changed in
any way.
---
 pkgs/development/python-modules/waitress-django/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/waitress-django/default.nix b/pkgs/development/python-modules/waitress-django/default.nix
index fad82f4952ce..44602cec2bcf 100644
--- a/pkgs/development/python-modules/waitress-django/default.nix
+++ b/pkgs/development/python-modules/waitress-django/default.nix
@@ -5,7 +5,11 @@ buildPythonPackage {
   version = "1.0.0";
   format = "setuptools";
 
-  src = ./.;
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.difference ./. ./default.nix;
+  };
+
   pythonPath = [ django waitress ];
   doCheck = false;
 
