From: "Raphael Neubert" <raphi.neubert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ola: fix error: template-id not allowed for constructor in C++20
Date: Tue, 21 Jan 2025 20:10:12 +0000
Message-ID: <375629.patch.9b3f7971376c@nixpkgs.nixlore.dev>
In-Reply-To: <375629@nixpkgs.nixlore.dev>
References: <375629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375629/commits/9b3f7971376c0e09702578724a1989df0a07c5c5
X-GitHub-Login: RaphaelNeubert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ola/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ola/default.nix b/pkgs/applications/misc/ola/default.nix
index e8642f86ded2..1ac44a057d09 100644
--- a/pkgs/applications/misc/ola/default.nix
+++ b/pkgs/applications/misc/ola/default.nix
@@ -15,6 +15,7 @@
   libmicrohttpd,
   perl,
   python3,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +28,13 @@ stdenv.mkDerivation rec {
     tag = version;
     hash = "sha256-8w8ZT3D/+8Pxl9z2KTXeydVxE5xiPjxZevgmMFgrblU=";
   };
-
+  patches = [
+    # Fix build error with GCC 14 due to stricter C++20 compliance (template-id in constructors)
+    (fetchpatch {
+      url = "https://github.com/OpenLightingProject/ola/commit/d9b9c78645c578adb7c07b692842e841c48310be.patch";
+      hash = "sha256-BplSqQv8ztWMpiX/M3/3wvf6LsPTBglh48gHlUoM6rw=";
+    })
+  ];
   nativeBuildInputs = [
     autoreconfHook
     bison
