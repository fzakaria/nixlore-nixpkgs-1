From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packges.torch: expose api in toplevel torch include dir
Date: Mon, 15 Apr 2024 20:36:08 +0000
Message-ID: <304361.patch.4143185744f0@nixpkgs.nixlore.dev>
In-Reply-To: <304361@nixpkgs.nixlore.dev>
References: <304361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304361/commits/4143185744f080114065bd7e403ff6effc4c5dfa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 3bd019375046..9e399e9dc696 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -462,6 +462,8 @@ in buildPythonPackage rec {
       $dev/share/cmake/Caffe2/Caffe2Targets-release.cmake \
       --replace \''${_IMPORT_PREFIX}/lib "$lib/lib"
 
+    ln -s $dev/include/torch/csrc/api/include/torch/* $dev/include/torch/
+
     mkdir $lib
     mv $out/${python.sitePackages}/torch/lib $lib/lib
     ln -s $lib/lib $out/${python.sitePackages}/torch/lib
