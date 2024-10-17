From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] caffe: fix build for glog 0.7.1
Date: Thu, 17 Oct 2024 02:35:44 +0000
Message-ID: <349183.patch.3781a1e44d13@nixpkgs.nixlore.dev>
In-Reply-To: <349183@nixpkgs.nixlore.dev>
References: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183/commits/3781a1e44d1320e60d9ebbbac1f1d4204b321efe
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/caffe/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
index f82cef9d881c..08fceeb3b580 100644
--- a/pkgs/applications/science/math/caffe/default.nix
+++ b/pkgs/applications/science/math/caffe/default.nix
@@ -102,6 +102,11 @@ stdenv.mkDerivation rec {
   });
 
   postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "# ---[ Flags" \
+                     "# ---[ Flags
+                     add_compile_definitions(GLOG_USE_GLOG_EXPORT)"
+
     substituteInPlace src/caffe/util/io.cpp --replace \
       'SetTotalBytesLimit(kProtoReadBytesLimit, 536870912)' \
       'SetTotalBytesLimit(kProtoReadBytesLimit)'
