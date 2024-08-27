From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] haka: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:12 +0000
Message-ID: <337609.patch.bb23ce29155e@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/bb23ce29155eee239f43bd5187b258a3f6dc8035
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/haka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/haka/default.nix b/pkgs/tools/security/haka/default.nix
index c51d582f4c0d..a6e7d5512ac7 100644
--- a/pkgs/tools/security/haka/default.nix
+++ b/pkgs/tools/security/haka/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, cmake, swig, wireshark, check, rsync, libpcap, gawk, libedit, pcre, nixosTests }:
+{ lib, stdenv, fetchurl, cmake, swig4, wireshark, check, rsync, libpcap, gawk, libedit, pcre, nixosTests }:
 
 let version = "0.3.0"; in
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   '';
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ swig wireshark check rsync libpcap gawk libedit pcre ];
+  buildInputs = [ swig4 wireshark check rsync libpcap gawk libedit pcre ];
 
   passthru.tests = { inherit (nixosTests) haka; };
 
