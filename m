From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/74] symforce: more dependencies yayyyyy
Date: Fri, 30 May 2025 06:59:33 +0000
Message-ID: <412266.patch.c4b8509764b5@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/c4b8509764b52203f4e84fe26a52d92971cb3c02
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symforce/default.nix        | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/symforce/default.nix b/pkgs/development/python-modules/symforce/default.nix
index 770cdd916d8d..9248a809d44d 100644
--- a/pkgs/development/python-modules/symforce/default.nix
+++ b/pkgs/development/python-modules/symforce/default.nix
@@ -14,6 +14,8 @@
   numpy,
   fmt_9,
   spdlog,
+  tl-optional,
+  metis,
 }:
 
 # TODO: This is WIP
@@ -33,6 +35,16 @@ buildPythonPackage rec {
     hash = "sha256-mEIszv14bHY/kCafIcXmG1h4sXQXTwVf5HhObDtm/SI=";
   };
 
+  postPatch = ''
+    substituteInPlace symforce/opt/CMakeLists.txt \
+      --replace-fail 'function(add_metis)' \
+      'function(add_metis)
+        find_package(METIS REQUIRED)
+        target_link_libraries(''${TARGET} PRIVATE METIS::METIS)
+      endfunction()
+      function(hacky_mchackface)'
+  '';
+
   patches = [
     ./latest-cmake.patch
     ./fix-pythonpath.patch
@@ -59,9 +71,15 @@ buildPythonPackage rec {
     numpy
     fmt
     spdlog
+    tl-optional
+    metis
   ];
 
   meta = {
+    description = "Fast symbolic computation, code generation, and nonlinear optimization for robotics";
+    homepage = "https://github.com/symforce-org/symforce";
+    changelog = "https://github.com/symforce-org/symforce/releases/tag/v${version}";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pandapip1 ];
   };
 }
