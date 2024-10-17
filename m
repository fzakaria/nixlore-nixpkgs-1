From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.opensfm: fix build for glog 0.7.1
Date: Thu, 17 Oct 2024 02:35:46 +0000
Message-ID: <349183.patch.54b1daf12304@nixpkgs.nixlore.dev>
In-Reply-To: <349183@nixpkgs.nixlore.dev>
References: <349183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349183/commits/54b1daf123045a460f3f7b29bbbcaae1cb829443
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index bfaa8b8f1b73..a8ca0fc5ab2e 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -55,6 +55,11 @@ buildPythonPackage rec {
     ./fix-scripts.patch
   ];
   postPatch = ''
+    substituteInPlace opensfm/src/CMakeLists.txt \
+      --replace-fail "####### Find Dependencies #######" \
+                     "####### Find Dependencies #######
+                     add_compile_definitions(GLOG_USE_GLOG_EXPORT)"
+
     rm opensfm/src/cmake/FindGlog.cmake
     rm opensfm/src/cmake/FindGflags.cmake
 
