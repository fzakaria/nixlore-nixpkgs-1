From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpid-cpp: unbreak by pinning boost
Date: Fri, 02 May 2025 23:06:19 +0000
Message-ID: <403776.patch.d432c233d260@nixpkgs.nixlore.dev>
In-Reply-To: <403776@nixpkgs.nixlore.dev>
References: <403776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403776/commits/d432c233d260183b80703a63051237662b989416
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/295069264
---
 pkgs/by-name/qp/qpid-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qp/qpid-cpp/package.nix b/pkgs/by-name/qp/qpid-cpp/package.nix
index 5d69a4c87416..61f415e6480b 100644
--- a/pkgs/by-name/qp/qpid-cpp/package.nix
+++ b/pkgs/by-name/qp/qpid-cpp/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchpatch,
   fetchurl,
-  boost,
+  boost183,
   cmake,
   libuuid,
   python3,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     python3
   ];
   buildInputs = [
-    boost
+    boost183
     libuuid
     ruby
   ];
