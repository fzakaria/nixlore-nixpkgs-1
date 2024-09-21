From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] libtiff: avoid parallel checking (partially)
Date: Sat, 21 Sep 2024 04:28:20 +0000
Message-ID: <343421.patch.9f92114fc85e@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/9f92114fc85e96f8c208fc92642205cee3a053bc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes issues apparently, so saving something like 10 seconds
isn't worth that hassle.  3/3 failures on Hydra:
https://hydra.nixos.org/build/274030385#tabs-buildsteps
---
 pkgs/by-name/li/libtiff/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
index 99fb5e644cfb..6622acf533a3 100644
--- a/pkgs/by-name/li/libtiff/package.nix
+++ b/pkgs/by-name/li/libtiff/package.nix
@@ -83,6 +83,9 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   doCheck = true;
+  # Avoid flakiness like https://gitlab.com/libtiff/libtiff/-/commit/94f6f7315b1
+  # - except that we have many x86_64-linux binaries depending on this already
+  enableParallelChecking = stdenv.system == "x86_64-linux";
 
   passthru = {
     tests = {
