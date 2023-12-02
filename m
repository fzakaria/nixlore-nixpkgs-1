From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] rocm-runtime: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:02 +0000
Message-ID: <271568.patch.f390e890eb57@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/f390e890eb57d4ce02e172aa02d757e118e124d8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 .../rocm-modules/5/rocm-runtime/default.nix    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/rocm-modules/5/rocm-runtime/default.nix b/pkgs/development/rocm-modules/5/rocm-runtime/default.nix
index 79174c7032f0..0b4ef7acd5ce 100644
--- a/pkgs/development/rocm-modules/5/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/5/rocm-runtime/default.nix
@@ -2,16 +2,16 @@
 , stdenv
 , fetchFromGitHub
 , rocmUpdateScript
-, pkg-config
 , cmake
-, xxd
-, rocm-device-libs
-, rocm-thunk
-, libelf
+, elfutils
 , libdrm
+, libxml2
 , numactl
+, pkg-config
+, rocm-device-libs
+, rocm-thunk
 , valgrind
-, libxml2
+, xxd
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,12 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    rocm-thunk
-    libelf
+    elfutils
     libdrm
+    libxml2
     numactl
+    rocm-thunk
     valgrind
-    libxml2
   ];
 
   postPatch = ''
