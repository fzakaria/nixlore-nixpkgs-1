From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages: disable tests on darwin (segfault)
Date: Tue, 24 Sep 2024 14:57:17 +0000
Message-ID: <344228.patch.322a4669bc71@nixpkgs.nixlore.dev>
In-Reply-To: <344228@nixpkgs.nixlore.dev>
References: <344228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344228/commits/322a4669bc71089d5a5b05289930a9b3c042261d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arviz/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 2d43abfd70b2..754ea282e83a 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
@@ -104,6 +105,9 @@ buildPythonPackage rec {
     "test_plot_pair"
   ];
 
+  # Tests segfault on darwin
+  doCheck = !stdenv.isDarwin;
+
   pythonImportsCheck = [ "arviz" ];
 
   meta = {
