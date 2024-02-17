From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glog: Enable pkg-config files
Date: Sat, 17 Feb 2024 20:39:48 +0000
Message-ID: <289608.patch.bd59d350bc83@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608/commits/bd59d350bc831c9810f8d6a1c590751a16dc7c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glog/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
index 164ab7ebe6a5..1a3f4c23d87c 100644
--- a/pkgs/development/libraries/glog/default.nix
+++ b/pkgs/development/libraries/glog/default.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation rec {
     # consumers of the CMake config file to fail at the configuration step.
     # Explicitly disabling unwind support sidesteps the issue.
     "-DWITH_UNWIND=OFF"
+    # Upstream disabled generation of pkg-config `.pc` files since
+    #     https://github.com/google/glog/releases/tag/v0.7.0
+    # because they are "undocumented and untested".
+    # Non-C++ dependents (that thus can't use CMake) may need them though
+    # to find `glog`, so we enable them.
+    "-DWITH_PKGCONFIG=ON"
   ];
 
   doCheck = true;
