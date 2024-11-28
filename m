From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icnsutil: include pillow dependency
Date: Thu, 28 Nov 2024 13:19:58 +0000
Message-ID: <359843.patch.f7ad6c0c05e3@nixpkgs.nixlore.dev>
In-Reply-To: <359843@nixpkgs.nixlore.dev>
References: <359843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359843/commits/f7ad6c0c05e317ba308be6d5bb88e4f46fb32d86
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pillow is neccessary for `icnsutil convert` to work

(cherry picked from commit 059ac8281d2c088794b41db74072393ac2b0bae5)
---
 pkgs/development/python-modules/icnsutil/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
index 8061c62feb22..6952aa33397f 100644
--- a/pkgs/development/python-modules/icnsutil/default.nix
+++ b/pkgs/development/python-modules/icnsutil/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   python,
   pythonOlder,
+  pillow,
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-tiq8h6s2noWLBIOIWcj8jfSqJFN01ee2uoHN4aFwn7s=";
   };
 
+  dependencies = [ pillow ];
+
   checkPhase = ''
     ${python.interpreter} tests/test_icnsutil.py
     ${python.interpreter} tests/test_cli.py
