From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] libtiff: avoid parallel checking (completely)
Date: Tue, 17 Sep 2024 21:40:07 +0000
Message-ID: <342653.patch.222485bb0c51@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/222485bb0c51df935629c464df206396434e746e
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See 9f92114fc85e96f8c208fc92642205cee3a053bc
---
 pkgs/by-name/li/libtiff/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
index 6622acf533a3..7ad8f84fc2a1 100644
--- a/pkgs/by-name/li/libtiff/package.nix
+++ b/pkgs/by-name/li/libtiff/package.nix
@@ -84,8 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   # Avoid flakiness like https://gitlab.com/libtiff/libtiff/-/commit/94f6f7315b1
-  # - except that we have many x86_64-linux binaries depending on this already
-  enableParallelChecking = stdenv.system == "x86_64-linux";
+  enableParallelChecking = false;
 
   passthru = {
     tests = {
