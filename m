From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] teamspeak_client: don't wrap with cc's libdir
Date: Thu, 07 Nov 2024 07:23:56 +0000
Message-ID: <354161.patch.f3840380fd31@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/f3840380fd3107712b9cadf0b17236cd6d91403e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pulls in the entire C compiler into the runtime closure. It works just fine
without this.
---
 .../networking/instant-messengers/teamspeak/client.nix        | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 6aa7e45ac117..649df6509a22 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -31,8 +31,6 @@ let
 
   arch = "amd64";
 
-  libDir = "lib64";
-
   deps = [
     zlib
     glib
@@ -109,7 +107,7 @@ stdenv.mkDerivation rec {
     patchelf --replace-needed libquazip.so ${quazip}/lib/libquazip1-qt5.so ts3client
     patchelf \
       --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath ${lib.makeLibraryPath deps}:$(cat $NIX_CC/nix-support/orig-cc)/${libDir} \
+      --set-rpath ${lib.makeLibraryPath deps} \
       --force-rpath \
       ts3client
   '';
