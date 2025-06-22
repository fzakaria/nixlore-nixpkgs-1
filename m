From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djangorestframework-stubs: build against setuptools >= 79.0.0
Date: Sun, 22 Jun 2025 13:41:10 +0000
Message-ID: <418992.patch.d9d70c30545a@nixpkgs.nixlore.dev>
In-Reply-To: <418992@nixpkgs.nixlore.dev>
References: <418992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418992/commits/d9d70c30545ae27a1b261b12f9aaf3d90bcd6621
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-stubs/default.nix              | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/djangorestframework-stubs/default.nix b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
index ea67da1c9209..b61f0261b345 100644
--- a/pkgs/development/python-modules/djangorestframework-stubs/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-stubs/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   django-stubs,
   fetchFromGitHub,
+  fetchpatch,
   mypy,
   py,
   coreapi,
@@ -31,6 +32,15 @@ buildPythonPackage rec {
     hash = "sha256-q/9tCMT79TMHIQ4KH8tiunaTt7L6IItwNYBFlbNxBcE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "revert-restrict-setuptools-version-to-79.0.0.patch";
+      url = "https://github.com/typeddjango/djangorestframework-stubs/pull/756.patch";
+      revert = true;
+      hash = "sha256-I2emAer75bwPrEYwH02QoVjekZ27Yp00PVDgKQII8Fo=";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
