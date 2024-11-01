From: "Sahil Katrekar" <sahilkatrekar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc: create multi-output derivation
Date: Fri, 01 Nov 2024 00:31:44 +0000
Message-ID: <352757.patch.629b6070a676@nixpkgs.nixlore.dev>
In-Reply-To: <352757@nixpkgs.nixlore.dev>
References: <352757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352757/commits/629b6070a67660efafebf560da54041098019a57
X-GitHub-Login: hbdch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes grpc into a multi-output derivation to reduce runtime
closure size. The "dev" grpc-dev output contains the header files, pkg-config
files, and CMake files. The "out" grpc output will contain the
libraries, binaries, and root certificates file.
---
 pkgs/development/libraries/grpc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index 1dd516ec99cf..189eeb78db0e 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation rec {
     # fix build of 1.63.0 and newer on darwin: https://github.com/grpc/grpc/issues/36654
   ] ++ (lib.optional stdenv.hostPlatform.isDarwin ./dynamic-lookup-darwin.patch);
 
+  outputs = [ "dev" "out" ];
+
   nativeBuildInputs = [ cmake pkg-config ]
     ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) grpc;
   propagatedBuildInputs = [ c-ares re2 zlib abseil-cpp ];
