From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.array-record: 0.5.0 -> 0.7.1
Date: Thu, 23 Jan 2025 08:01:15 +0000
Message-ID: <376040.patch.28177221cb1e@nixpkgs.nixlore.dev>
In-Reply-To: <376040@nixpkgs.nixlore.dev>
References: <376040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376040/commits/28177221cb1e24acdce4435aa5b45b4706c3f43d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/array-record/default.nix   | 27 +++++++------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
index 83385b535429..e151d2aa071e 100644
--- a/pkgs/development/python-modules/array-record/default.nix
+++ b/pkgs/development/python-modules/array-record/default.nix
@@ -7,18 +7,14 @@
   fetchPypi,
   absl-py,
   etils,
-  importlib-resources,
-  typing-extensions,
-  zipp,
 }:
 
 buildPythonPackage rec {
   pname = "array-record";
-  version = "0.5.0";
+  version = "0.7.1";
   format = "wheel";
 
-  # As of 2023-10-31, PyPI includes wheels for Python 3.9, 3.10, and 3.11.
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.12";
+  disabled = pythonOlder "3.10" || pythonAtLeast "3.13";
 
   src =
     let
@@ -33,28 +29,25 @@ buildPythonPackage rec {
       platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
       hash =
         {
-          cp39 = "sha256-BzMOVue7E1S1+5+XTcPELko81ujc9MbmqLhNsU7pqO0=";
-          cp310 = "sha256-eUD9pQu9GsbV8MPD1MiF3Ihr+zYioSOo6P15hYIwPYo=";
-          cp311 = "sha256-rAmkI3EIZPYiXrxFowfDC0Gf3kRw0uX0i6Kx6Zu+hNM=";
+          cp310 = "sha256-JDaj1iJy1BQ7fHjmCbGQkNqG5rIRuwTwENbanM9a8hg=";
+          cp311 = "sha256-QVynMK9t0BnEtgdfbJ5T3s7N02i0XD2siUSRxKtrI+M=";
+          cp312 = "sha256-xJJGm6kLQ2/TzVYTrBtQ1Hqky1odHfbhe/g+PSSYt1c=";
         }
         .${pyShortVersion} or (throw "${pname} is missing hash for ${pyShortVersion}");
     };
 
-  propagatedBuildInputs = [
+  dependencies = [
     absl-py
     etils
-    importlib-resources
-    typing-extensions
-    zipp
-  ];
+  ] ++ etils.optional-dependencies.epath;
 
   pythonImportsCheck = [ "array_record" ];
 
-  meta = with lib; {
+  meta = {
     description = "ArrayRecord is a new file format derived from Riegeli, achieving a new frontier of IO efficiency";
     homepage = "https://github.com/google/array_record";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ GaetanLepage ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = [ "x86_64-linux" ];
   };
 }
