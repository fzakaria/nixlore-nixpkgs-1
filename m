From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! python3Packages.uvloop: use system libuv
Date: Mon, 28 Oct 2024 11:59:02 +0000
Message-ID: <351870.patch.a421211398ec@nixpkgs.nixlore.dev>
In-Reply-To: <351870@nixpkgs.nixlore.dev>
References: <351870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351870/commits/a421211398ec5c89ff17af949c0f216e877d375c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvloop/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 5b0bf42e70df..881be880d9d9 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -32,6 +32,13 @@ buildPythonPackage rec {
     hash = "sha256-O/ErD9poRHgGp62Ee/pZFhMXcnXTW2ckse5XP6o3BOM=";
   };
 
+  postPatch = ''
+    rm -rf vendor
+
+    substituteInPlace setup.py \
+      --replace-fail "use_system_libuv = False" "use_system_libuv = True"
+  '';
+
   build-system = [
     cython
     setuptools
@@ -39,11 +46,6 @@ buildPythonPackage rec {
 
   env.LIBUV_CONFIGURE_HOST = stdenv.hostPlatform.config;
 
-  pypaBuildFlags = [
-    "-C--global-option=build_ext"
-    "-C--global-option=--use-system-libuv"
-  ];
-
   buildInputs =
     [ libuv ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
