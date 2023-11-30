From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchipfs: default to unfree
Date: Thu, 30 Nov 2023 15:04:01 +0000
Message-ID: <271210.patch.da3303e8e9b9@nixpkgs.nixlore.dev>
In-Reply-To: <271210@nixpkgs.nixlore.dev>
References: <271210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271210/commits/da3303e8e9b91360826e20ed508b84589558e42f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not accidentally redistribute warez on hydra
---
 pkgs/build-support/fetchipfs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix
index 0cbb094d6003..9a78b71ca105 100644
--- a/pkgs/build-support/fetchipfs/default.nix
+++ b/pkgs/build-support/fetchipfs/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, lib
 , curl
 }:
 
@@ -41,8 +42,9 @@ if (!hasHash) then throw "Specify sha for fetchipfs fixed-output derivation" els
           postFetch
           ipfs
           url
-          port
-          meta;
+          port;
+
+  meta = { license = lib.licenses.unfree; } // meta;
 
   # Doing the download on a remote machine just duplicates network
   # traffic, so don't do that.
