From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python312Packages.numpy_2: add a coreIncludeDir passthru attribute
Date: Mon, 15 Jul 2024 17:45:27 +0000
Message-ID: <327437.patch.36e6011e1891@nixpkgs.nixlore.dev>
In-Reply-To: <327437@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437/commits/36e6011e18914c84666cd8b0f2227e5e19b80ad6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index f378f67053f4..3855a34f5bb2 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -167,6 +167,7 @@ buildPythonPackage rec {
     blasImplementation = blas.implementation;
     inherit cfg;
     isNumpy2 = true;
+    coreIncludeDir = "${python.sitePackages}/numpy/_core/include";
     tests = {
       inherit sage;
     };
