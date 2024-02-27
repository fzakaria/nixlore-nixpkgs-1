From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bear: use ninja
Date: Tue, 27 Feb 2024 12:28:44 +0000
Message-ID: <291814.patch.d185b1748380@nixpkgs.nixlore.dev>
In-Reply-To: <291814@nixpkgs.nixlore.dev>
References: <291814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291814/commits/d185b17483804c421ff25a9674ae65db4d06427f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3637fa5b79a6b55d0bdcdda101d00411aa16f804)
---
 pkgs/development/tools/build-managers/bear/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bear/default.nix b/pkgs/development/tools/build-managers/bear/default.nix
index 949225aeb226..a79520e8fd56 100644
--- a/pkgs/development/tools/build-managers/bear/default.nix
+++ b/pkgs/development/tools/build-managers/bear/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , fetchpatch
 , cmake
+, ninja
 , pkg-config
 , grpc
 , protobuf
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
 
     # Used for functional tests, which run during buildPhase.
