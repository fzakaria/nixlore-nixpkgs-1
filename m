From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] zsnes: amend fortify3 patch and fix initialization
Date: Thu, 02 Nov 2023 01:40:32 +0000
Message-ID: <264922.patch.b867bc357aa5@nixpkgs.nixlore.dev>
In-Reply-To: <264922@nixpkgs.nixlore.dev>
References: <264922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264922/commits/b867bc357aa5c3825b1effecf485635c963f4863
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was too eager fixing out-of-bounds access and did not notice that
loop increment is `+= 4` instead of `+= 1`. The loop condition was fine
as is.
---
 pkgs/applications/emulators/zsnes/fortify3.patch | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/applications/emulators/zsnes/fortify3.patch b/pkgs/applications/emulators/zsnes/fortify3.patch
index 83a67b8b7e87..cbd55a1c7af1 100644
--- a/pkgs/applications/emulators/zsnes/fortify3.patch
+++ b/pkgs/applications/emulators/zsnes/fortify3.patch
@@ -18,12 +18,3 @@ Detected by _FORTIFY_SOURCE=3:
  extern unsigned char SPCRAM[65472];
  unsigned char *SPCState = SPCRAM;
  
-@@ -1456,7 +1456,7 @@ void clearmem()
-   memset(pal16b, 0, 1024);
-   memset(pal16bcl, 0, 1024);
-   memset(pal16bclha, 0, 1024);
--  for (i=0 ; i<1024 ; i+=4)
-+  for (i=0 ; i<1024-4 ; i+=4)
-   {
-     memset(pal16bxcl+i, 255, 2);
-     memset(pal16bxcl+i+2, 0, 2);
