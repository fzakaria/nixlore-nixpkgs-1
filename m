From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencv: fix cross compliation by patching protoc exe path
Date: Tue, 10 Jun 2025 14:20:58 +0000
Message-ID: <415591.patch.7b1dc1fb57c4@nixpkgs.nixlore.dev>
In-Reply-To: <415591@nixpkgs.nixlore.dev>
References: <415591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415591/commits/7b1dc1fb57c482e5174e8875a81f884ca0af5c2a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- patch opencv dnn cmakelists.txt to pass correct protoc_exe which
allows cross compilation (upstream merged patch)

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/libraries/opencv/4.x.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index dd62e5398981..71a01a546771 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   unzip,
@@ -300,6 +301,13 @@ effectiveStdenv.mkDerivation {
   patches =
     [
       ./cmake-don-t-use-OpenCVFindOpenEXR.patch
+      # NOTE: remove patch in opencv v4.12.0 (next release)
+      # https://github.com/opencv/opencv/pull/27428
+      # it is required to allow cross compilation by letting PROTOC_EXE be set by protobuf hook
+      (fetchpatch2 {
+        url = "https://github.com/opencv/opencv/commit/bbe2f50b5d50a282b2260100be9e559067e55fbf.patch?full_index=1";
+        hash = "sha256-T+zmrOeyEmNyu1hJPDGUub59EMXwe6ZqP6PV/tDJFCk=";
+      })
     ]
     ++ optionals enableCuda [
       ./cuda_opt_flow.patch
