From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.zconfig: relax setuptools dependency
Date: Mon, 03 Feb 2025 06:58:43 +0000
Message-ID: <379034.patch.eb8b2b343055@nixpkgs.nixlore.dev>
In-Reply-To: <379034@nixpkgs.nixlore.dev>
References: <379034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379034/commits/eb8b2b3430556d424e0e3de81e2b98e817aec734
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zconfig/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zconfig/default.nix b/pkgs/development/python-modules/zconfig/default.nix
index 4596116fea91..1528e81361f2 100644
--- a/pkgs/development/python-modules/zconfig/default.nix
+++ b/pkgs/development/python-modules/zconfig/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage rec {
 
   patches = lib.optional stdenv.hostPlatform.isMusl ./remove-setlocale-test.patch;
 
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail 'setuptools <= 75.6.0' 'setuptools'
+  '';
+
   build-system = [ setuptools ];
 
   buildInputs = [
