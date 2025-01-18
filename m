From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] datrie: fix build (#373250)
Date: Sat, 18 Jan 2025 21:05:58 +0000
Message-ID: <374888.patch.d0ae1ca0aa98@nixpkgs.nixlore.dev>
In-Reply-To: <374888@nixpkgs.nixlore.dev>
References: <374888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374888/commits/d0ae1ca0aa981977968d781518d8213dc4ac981e
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datrie/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datrie/default.nix b/pkgs/development/python-modules/datrie/default.nix
index 4c6de5beccd9..c76e36e6b21f 100644
--- a/pkgs/development/python-modules/datrie/default.nix
+++ b/pkgs/development/python-modules/datrie/default.nix
@@ -24,12 +24,15 @@ buildPythonPackage rec {
       --replace '"pytest-runner", ' ""
   '';
 
-  nativeBuildInputs = [
+  dependencies = [
     setuptools
     wheel
     cython
   ];
 
+  # workaround https://github.com/pytries/datrie/issues/101
+  env.CFLAGS = "-Wno-error=incompatible-pointer-types";
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
