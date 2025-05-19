From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.turrishw: disable tests on darwin
Date: Mon, 19 May 2025 20:46:20 +0000
Message-ID: <408859.patch.cb6f5a6d1ab5@nixpkgs.nixlore.dev>
In-Reply-To: <408859@nixpkgs.nixlore.dev>
References: <408859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408859/commits/cb6f5a6d1ab55f39c598428b97fe3ee0bddc52da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/turrishw/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/turrishw/default.nix b/pkgs/development/python-modules/turrishw/default.nix
index 5fa6fad67804..8f5378f6ef4e 100644
--- a/pkgs/development/python-modules/turrishw/default.nix
+++ b/pkgs/development/python-modules/turrishw/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -25,6 +26,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Tests don't work on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   pythonImportsCheck = [ "turrishw" ];
 
   meta = {
