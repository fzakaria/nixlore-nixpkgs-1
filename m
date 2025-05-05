From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mmengine: fix pytorch 2.6.0 compat
Date: Mon, 05 May 2025 11:31:50 +0000
Message-ID: <404344.patch.2462d73f29f2@nixpkgs.nixlore.dev>
In-Reply-To: <404344@nixpkgs.nixlore.dev>
References: <404344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404344/commits/2462d73f29f26475de0a9f04e037368da685cdf5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmengine/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
index 8a247f5979c6..ecedb608e878 100644
--- a/pkgs/development/python-modules/mmengine/default.nix
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -41,6 +42,16 @@ buildPythonPackage rec {
     hash = "sha256-hQnwenuxHQwl+DwQXbIfsKlJkmcRvcHV1roK7q2X1KA=";
   };
 
+  patches = [
+    # Explicitly disable weights_only in torch.load calls
+    # https://github.com/open-mmlab/mmengine/pull/1650
+    (fetchpatch {
+      name = "torch-2.6.0-compat.patch";
+      url = "https://github.com/open-mmlab/mmengine/pull/1650/commits/c21b8431b2c625560a3866c65328cff0380ba1f8.patch";
+      hash = "sha256-SLr030IdYD9wM/jPJuZd+Dr1jjFx/5/YkJj/IwhnNQg=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
