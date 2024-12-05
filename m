From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netperf: gcc-14 fixes
Date: Thu, 05 Dec 2024 00:52:19 +0000
Message-ID: <361922.patch.e92f64c7619d@nixpkgs.nixlore.dev>
In-Reply-To: <361922@nixpkgs.nixlore.dev>
References: <361922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361922/commits/e92f64c7619ddaeef991c141aa13bb980931805c
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

define _GNU_SOURCE to get function prototypes for splice and
sched_setaffinity
---
 pkgs/by-name/ne/netperf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netperf/package.nix b/pkgs/by-name/ne/netperf/package.nix
index 7722ab479c56..bc58657480ca 100644
--- a/pkgs/by-name/ne/netperf/package.nix
+++ b/pkgs/by-name/ne/netperf/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   autoreconfPhase = ''
     autoreconf -i -I src/missing/m4
   '';
-  configureFlags = [ "--enable-demo" ];
+  configureFlags = [ "--enable-demo" "CFLAGS=-D_GNU_SOURCE" ];
   enableParallelBuilding = true;
 
   meta = {
