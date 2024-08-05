From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyfwup: drop setuptools-git-versioning
Date: Mon, 05 Aug 2024 23:24:59 +0000
Message-ID: <332596.patch.1de931f2335c@nixpkgs.nixlore.dev>
In-Reply-To: <332596@nixpkgs.nixlore.dev>
References: <332596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332596/commits/1de931f2335ca890d5a87565ca4065641027618c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfwup/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyfwup/default.nix b/pkgs/development/python-modules/pyfwup/default.nix
index 82ec5095ac2c..ae3bb2ca109b 100644
--- a/pkgs/development/python-modules/pyfwup/default.nix
+++ b/pkgs/development/python-modules/pyfwup/default.nix
@@ -6,7 +6,6 @@
   tqdm,
   libusb1,
   setuptools,
-  setuptools-git-versioning,
   pythonOlder,
 }:
 
@@ -25,16 +24,19 @@ buildPythonPackage rec {
     hash = "sha256-Kyc3f8beTg0W1+U7SvZuNPN1pdsco9rBUfoEtR7AI44=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools-git-versioning<2"' "" \
+      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+  '';
+
   dependencies = [
     pyusb
     tqdm
     libusb1
   ];
 
-  build-system = [
-    setuptools
-    setuptools-git-versioning
-  ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [
     "fwup"
