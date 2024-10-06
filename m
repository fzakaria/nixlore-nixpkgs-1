From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boost: fix Darwin cross-compilation
Date: Sun, 06 Oct 2024 21:56:45 +0000
Message-ID: <346954.patch.6bda1a3ef428@nixpkgs.nixlore.dev>
In-Reply-To: <346954@nixpkgs.nixlore.dev>
References: <346954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346954/commits/6bda1a3ef42875b101bc178fc09b85836fb6514f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b2 tries to invoke the linker without a prefix, which fails.
---
 pkgs/development/libraries/boost/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 9c6fb3e67203..94ee8c236423 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -181,6 +181,8 @@ stdenv.mkDerivation {
     cat << EOF >> user-config.jam
     using clang-darwin : : ${stdenv.cc.targetPrefix}c++
       : <linkflags>"-rpath $out/lib/"
+        <archiver>$AR
+        <ranlib>$RANLIB
       ;
     EOF
   ''
