From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lmfit: patch a test failure with uncertainties 3.2.3
Date: Mon, 21 Apr 2025 23:17:42 +0000
Message-ID: <400685.patch.58bb6b61e443@nixpkgs.nixlore.dev>
In-Reply-To: <400685@nixpkgs.nixlore.dev>
References: <400685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400685/commits/58bb6b61e44346463da6d803d315c95cdf6f63bf
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmfit/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
index 87e201634e7b..bbc8cc7670ef 100644
--- a/pkgs/development/python-modules/lmfit/default.nix
+++ b/pkgs/development/python-modules/lmfit/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
   asteval,
   dill,
   fetchPypi,
@@ -26,6 +27,13 @@ buildPythonPackage rec {
     inherit pname version;
     hash = "sha256-czIea4gfL2hiNXIaffwCr2uw8DCiXv62Zjj2KxxgU6E=";
   };
+  patches = [
+    # https://github.com/lmfit/lmfit-py/issues/999
+    (fetchpatch {
+      url = "https://github.com/lmfit/lmfit-py/commit/d4f4e3755d50cb9720c616fcff2cd7b58fbabba5.patch";
+      hash = "sha256-h1WK3ajnoX3pOZOduFBKpPz3exfoKzkbO/QNgROLT7c=";
+    })
+  ];
 
   postPatch = ''
     substituteInPlace pyproject.toml \
