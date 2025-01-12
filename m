From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datrie: fix build
Date: Sun, 12 Jan 2025 18:04:12 +0000
Message-ID: <373250.patch.964456db6178@nixpkgs.nixlore.dev>
In-Reply-To: <373250@nixpkgs.nixlore.dev>
References: <373250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373250/commits/964456db61782f30415c70a60dc5ae46950f22ac
X-GitHub-Login: veprbl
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
