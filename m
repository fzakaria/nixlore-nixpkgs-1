From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix NFD compilation
Date: Sat, 01 Feb 2025 12:50:04 +0000
Message-ID: <378537.patch.19e2517c5d35@nixpkgs.nixlore.dev>
In-Reply-To: <378537@nixpkgs.nixlore.dev>
References: <378537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378537/commits/19e2517c5d356b7c9754798883a040991e0de6d4
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning boost version to 1.86.
Latest version (1.87) seems to break websocketpp
---
 pkgs/by-name/nf/nfd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
index 203969852617..ebf53f721914 100644
--- a/pkgs/by-name/nf/nfd/package.nix
+++ b/pkgs/by-name/nf/nfd/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  boost,
+  boost186,
   fetchFromGitHub,
   libpcap,
   ndn-cxx,
@@ -44,8 +44,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional withWebSocket websocketpp
     ++ lib.optional withSystemd systemd;
   wafConfigureFlags = [
-    "--boost-includes=${boost.dev}/include"
-    "--boost-libs=${boost.out}/lib"
+    "--boost-includes=${boost186.dev}/include"
+    "--boost-libs=${boost186.out}/lib"
   ] ++ lib.optional (!withWebSocket) "--without-websocket";
 
   meta = with lib; {
