From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] teamspeak_client: use regular libcxx
Date: Thu, 07 Nov 2024 07:23:57 +0000
Message-ID: <354161.patch.c056c7dd7a11@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/c056c7dd7a110dc296268d3473748dfa142ff2b9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reason to use the one from LLVM.
---
 .../networking/instant-messengers/teamspeak/client.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 649df6509a22..cd9c8de55df6 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -24,7 +24,7 @@
   quazip,
   which,
   perl,
-  llvmPackages,
+  libcxx,
 }:
 
 let
@@ -56,7 +56,7 @@ let
     qtwebsockets
     libpulseaudio
     quazip
-    llvmPackages.libcxx
+    libcxx
   ];
 
   desktopItem = makeDesktopItem {
