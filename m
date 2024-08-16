From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.tensorflow-bin: Use cuda_compat on Jetsons
Date: Fri, 16 Aug 2024 01:40:06 +0000
Message-ID: <334996.patch.cc47f0039120@nixpkgs.nixlore.dev>
In-Reply-To: <334996@nixpkgs.nixlore.dev>
References: <334996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334996/commits/cc47f00391200ee643a28fb3c91dfec20f213063
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/bin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index a1849bcb53e2..9b3ee33e1977 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -95,7 +95,8 @@ buildPythonPackage {
   build-system = [
     distutils
     wheel
-  ] ++ lib.optionals cudaSupport [ addDriverRunpath ];
+  ] ++ lib.optionals cudaSupport ([ addDriverRunpath ]
+    ++ lib.optionals cudaPackages.cudaFlags.isJetsonBuild [ cudaPackages.autoAddCudaCompatRunpath ]);
 
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
