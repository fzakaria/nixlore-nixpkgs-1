From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] glog: Enable pkg-config files
Date: Thu, 17 Oct 2024 02:35:41 +0000
Message-ID: <349183.patch.cff6f5760680@nixpkgs.nixlore.dev>
In-Reply-To: <349183@nixpkgs.nixlore.dev>
References: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183/commits/cff6f5760680e0d4264a0a596e174cc4b6af278b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glog/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/glog/default.nix b/pkgs/development/libraries/glog/default.nix
index 3b517cd826a2..a06d08916c98 100644
--- a/pkgs/development/libraries/glog/default.nix
+++ b/pkgs/development/libraries/glog/default.nix
@@ -31,6 +31,12 @@ stdenv.mkDerivation rec {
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
 
   env.GTEST_FILTER =
