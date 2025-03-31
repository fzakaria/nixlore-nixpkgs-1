From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.ray-cpp: init at 2.44.0
Date: Mon, 31 Mar 2025 13:03:43 +0000
Message-ID: <394916.patch.6ca8e0cd9c59@nixpkgs.nixlore.dev>
In-Reply-To: <394916@nixpkgs.nixlore.dev>
References: <394916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394916/commits/6ca8e0cd9c59117e86f5d45f9430ea2c8462a054
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ray/default.nix            | 100 ++++++++++++------
 .../python-modules/ray/prefetch.sh            |  20 ++--
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 84 insertions(+), 38 deletions(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index c824c2747c92..f996a7a9e434 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -26,6 +26,8 @@
   cupy,
   # client
   grpcio,
+  # cpp
+  ray-cpp,
   # data
   fsspec,
   numpy,
@@ -62,10 +64,12 @@
   pyopenssl,
   # tune
   tensorboardx,
+
+  cpp ? false,
 }:
 
 let
-  pname = "ray";
+  pname = "ray" + lib.optionalString cpp "-cpp";
   version = "2.44.0";
 in
 buildPythonPackage rec {
@@ -85,40 +89,71 @@ buildPythonPackage rec {
       };
       # ./pkgs/development/python-modules/ray/prefetch.sh
       # Results are in ./ray-hashes.nix
-      hashes = {
-        x86_64-linux = {
-          cp39 = "sha256-Ucy9W/gEXWnx+NL4WpL2aoKBjz2S1wx3xmJ1eYHDDZ8=";
-          cp310 = "sha256-tP29SytbReQT3Bahmkq/UADTbDxYVJCNykaXMj/11+E=";
-          cp311 = "sha256-hk8KabPNfKTrcEP3953JzotxosmC7ux/EX9I8oRrcTw=";
-          cp312 = "sha256-DWWsUjgB5Ao5e79VL0BoZ7uUad0mEEbKY83C7DEQ24c=";
-        };
-        aarch64-linux = {
-          cp39 = "sha256-Lxj0j8N95kAxXZNgECbfqiPwr0y6jwd9sT8dd+mR2a8=";
-          cp310 = "sha256-qZ+7mtLBryIYcNhrio49WcGKVROt3p1wiKSiddxZ2n8=";
-          cp311 = "sha256-wzcjfnqKHYcC3PZ+CpjqjNTsA1fSiL8IFviZDCWNi8M=";
-          cp312 = "sha256-KpEeaZ5IOsSHkRC2CLBrNeYCGRwOe5cybKSXxcqv5qg=";
-        };
-        x86_64-darwin = {
-          cp39 = "sha256-4373wSlDArrp2SFoCi2jR5iMHh4qmCo+coktEa4A4j4=";
-          cp310 = "sha256-YyeQwyfmkxp6jMrd6P06+utzrTgvh99N1HpSyov+BRw=";
-          cp311 = "sha256-++SDLLLvz8BJPqR0K0gosesNq8/t+H9kvmvh0M6HTGk=";
-          cp312 = "sha256-U9x16itP2GnqSmzKneXgKqJPLw0Y4KCLinZasr5l3Rw=";
-        };
-        aarch64-darwin = {
-          cp39 = "sha256-Ef62eG+CAQRke2aiklRVNsA36Cl/FP4BI0t7JN2PJzk=";
-          cp310 = "sha256-XfvyazCuw35dRCXGYBReVSApmohVMkaG4vF/yGAb9Mg=";
-          cp311 = "sha256-Uzcifcn4CEKAwpRWmIokTKm0zg+8c4XXMHASD0fkaXk=";
-          cp312 = "sha256-OY6b4ZPJf3NK8Bnw76zh9FyUGVuW7MSmR61gdlDfVyw=";
-        };
-      };
+      hashes =
+        {
+          ray = {
+            x86_64-linux = {
+              cp39 = "sha256-Ucy9W/gEXWnx+NL4WpL2aoKBjz2S1wx3xmJ1eYHDDZ8=";
+              cp310 = "sha256-tP29SytbReQT3Bahmkq/UADTbDxYVJCNykaXMj/11+E=";
+              cp311 = "sha256-hk8KabPNfKTrcEP3953JzotxosmC7ux/EX9I8oRrcTw=";
+              cp312 = "sha256-DWWsUjgB5Ao5e79VL0BoZ7uUad0mEEbKY83C7DEQ24c=";
+            };
+            aarch64-linux = {
+              cp39 = "sha256-Lxj0j8N95kAxXZNgECbfqiPwr0y6jwd9sT8dd+mR2a8=";
+              cp310 = "sha256-qZ+7mtLBryIYcNhrio49WcGKVROt3p1wiKSiddxZ2n8=";
+              cp311 = "sha256-wzcjfnqKHYcC3PZ+CpjqjNTsA1fSiL8IFviZDCWNi8M=";
+              cp312 = "sha256-KpEeaZ5IOsSHkRC2CLBrNeYCGRwOe5cybKSXxcqv5qg=";
+            };
+            x86_64-darwin = {
+              cp39 = "sha256-4373wSlDArrp2SFoCi2jR5iMHh4qmCo+coktEa4A4j4=";
+              cp310 = "sha256-YyeQwyfmkxp6jMrd6P06+utzrTgvh99N1HpSyov+BRw=";
+              cp311 = "sha256-++SDLLLvz8BJPqR0K0gosesNq8/t+H9kvmvh0M6HTGk=";
+              cp312 = "sha256-U9x16itP2GnqSmzKneXgKqJPLw0Y4KCLinZasr5l3Rw=";
+            };
+            aarch64-darwin = {
+              cp39 = "sha256-Ef62eG+CAQRke2aiklRVNsA36Cl/FP4BI0t7JN2PJzk=";
+              cp310 = "sha256-XfvyazCuw35dRCXGYBReVSApmohVMkaG4vF/yGAb9Mg=";
+              cp311 = "sha256-Uzcifcn4CEKAwpRWmIokTKm0zg+8c4XXMHASD0fkaXk=";
+              cp312 = "sha256-OY6b4ZPJf3NK8Bnw76zh9FyUGVuW7MSmR61gdlDfVyw=";
+            };
+          };
+          ray-cpp = {
+            x86_64-linux = {
+              cp39 = "sha256-kTaV6QALTT8jNAHqQ82uziec6lqN84iIjZiH5qazRZ8=";
+              cp310 = "sha256-t/VCAL3iQzPb2rspg73hUCUDyd84xZmlAJJoYOtihRU=";
+              cp311 = "sha256-t4hSRczqsvf37ECbmDqR4iq0JxKkAdrQ/oW+0O9di/Q=";
+              cp312 = "sha256-BC/m+rdF97/Jp5X9njHSxMSEy4Pi438uHJupr525x1w=";
+            };
+            aarch64-linux = {
+              cp39 = "sha256-jingq//nNG8Wj0AtruPH8qSD4plRb9E1525SX3hcohQ=";
+              cp310 = "sha256-W+K4uhwDQT3Xrp/oqZfhcBWAIDUIfqAtQy/fQ4xsmVI=";
+              cp311 = "sha256-x9SHTi1nSRJO1WmmGTdh3gusqNkOCK/zKrp5qGFbFu8=";
+              cp312 = "sha256-9ncekE1QI38SnsBEefDLo2PlE9MsPFiF/4z5/HAK6Vk=";
+            };
+            x86_64-darwin = {
+              cp39 = "sha256-qjKT+zkv1+ZC3bBo1WQOQK16o1Oqor/JVmUGi/zSo4Y=";
+              cp310 = "sha256-rnumGJAOtDQZYkbj5OZ/wPCOFhNApR7kXV6843JPQ5g=";
+              cp311 = "sha256-z5W/Oe0bCbFmyaNtC4rCQloEASuYWp7KJkNbvo241jE=";
+              cp312 = "sha256-60bNO5Ed+itmSy2EFHFPHLiE9zpfJ6WDiQf46JUX2QA=";
+            };
+            aarch64-darwin = {
+              cp39 = "sha256-M0V+fkdPKhLdb0gjdk3T9WfwQCebdSGNaQqe7w5qUyc=";
+              cp310 = "sha256-DYMdyTb+8USP+COvMd5CkccgKD/Wp6Pqa6saaRBgDjg=";
+              cp311 = "sha256-ZBVxVJD2GiiSeNKl1XdjJZZUSJueJHeJj2RsCBb/bs0=";
+              cp312 = "sha256-j3YfioT2siNwtaVUCB5XILvQqYfM/E7WDRjcEiF9KOA=";
+            };
+          };
+        }
+        .${pname};
     in
     fetchPypi {
-      inherit pname version format;
+      pname = "ray" + lib.optionalString cpp "_cpp";
+      inherit version format;
       dist = pyShortVersion;
       python = pyShortVersion;
       abi = pyShortVersion;
       platform = platforms.${stdenv.hostPlatform.system} or { };
-      sha256 = hashes.${stdenv.hostPlatform.system}.${pyShortVersion} or { };
+      hash = hashes.${stdenv.hostPlatform.system}.${pyShortVersion} or { };
     };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -147,6 +182,7 @@ buildPythonPackage rec {
       cupy
     ];
     client = [ grpcio ];
+    cpp = [ ray-cpp ];
     data = [
       fsspec
       numpy
@@ -209,12 +245,16 @@ buildPythonPackage rec {
     ];
   };
 
-  postInstall = ''
+  postInstall = lib.optionalString (!cpp) ''
     chmod +x $out/${python.sitePackages}/ray/core/src/ray/{gcs/gcs_server,raylet/raylet}
   '';
 
   pythonImportsCheck = [ "ray" ];
 
+  passthru.tests = {
+    inherit ray-cpp;
+  };
+
   meta = {
     description = "Unified framework for scaling AI and Python applications";
     homepage = "https://github.com/ray-project/ray";
diff --git a/pkgs/development/python-modules/ray/prefetch.sh b/pkgs/development/python-modules/ray/prefetch.sh
index 81276a01783f..c538760a3ab9 100755
--- a/pkgs/development/python-modules/ray/prefetch.sh
+++ b/pkgs/development/python-modules/ray/prefetch.sh
@@ -6,23 +6,27 @@ outfile="ray-hashes.nix"
 echo "" >$outfile
 
 prefetch() {
-    package_attr="python${1}Packages.ray"
-    echo "Fetching hash for $package_attr on $2"
+    package_attr="python${2}Packages.${1}"
+    echo "Fetching hash for $package_attr on $3"
 
-    expr="(import <nixpkgs> { system = \"$2\"; }).$package_attr.src.url"
+    expr="(import <nixpkgs> { system = \"$3\"; }).$package_attr.src.url"
     url=$(NIX_PATH=.. nix-instantiate --eval -E "$expr" | jq -r)
 
     sha256=$(nix-prefetch-url "$url")
     hash=$(nix hash convert --to sri --hash-algo sha256 "$sha256")
 
-    echo -e "  cp${1} = \"${hash}\";" >>$outfile
+    echo -e "    cp${2} = \"${hash}\";" >>$outfile
     echo
 }
 
-for system in "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"; do
-    echo "${system} = {" >>$outfile
-    for python_version in "39" "310" "311" "312"; do
-        prefetch "$python_version" "$system"
+for package_name in "ray" "ray-cpp"; do
+    echo "${package_name} = {" >>$outfile
+    for system in "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"; do
+        echo "  ${system} = {" >>$outfile
+        for python_version in "39" "310" "311" "312"; do
+            prefetch "$package_name" "$python_version" "$system"
+        done
+        echo "  };" >>$outfile
     done
     echo "};" >>$outfile
 done
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f725c55c9c1..7967e1c6a7ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14678,6 +14678,8 @@ self: super: with self; {
 
   ray = callPackage ../development/python-modules/ray { };
 
+  ray-cpp = callPackage ../development/python-modules/ray { cpp = true; };
+
   raylib-python-cffi = callPackage ../development/python-modules/raylib-python-cffi { };
 
   razdel = callPackage ../development/python-modules/razdel { };
