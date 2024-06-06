From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildah: add passt as runtime input via CONTAINERS_HELPER_BINARY_DIR
Date: Thu, 06 Jun 2024 14:56:30 +0000
Message-ID: <317771.patch.32335ead3d99@nixpkgs.nixlore.dev>
In-Reply-To: <317771@nixpkgs.nixlore.dev>
References: <317771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317771/commits/32335ead3d99149c91d4f6828658b0b50eacb6d5
X-GitHub-Login: invokes-su
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildah added support for pasta as an option in --network.
(https://github.com/containers/buildah/commit/74b885b9e23f6e4d973ac7f521c16b02d7676789)

Fixes failures happening with:

error running container: did not get container start message from parent: EOF
Error: setup network: could not find pasta, the network namespace can't be configured: exec: "pasta": executable file not found in $PATH
---
 pkgs/development/tools/buildah/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/buildah/wrapper.nix b/pkgs/development/tools/buildah/wrapper.nix
index 7b9a672d6993..b5042ae1b827 100644
--- a/pkgs/development/tools/buildah/wrapper.nix
+++ b/pkgs/development/tools/buildah/wrapper.nix
@@ -14,6 +14,7 @@
 , iptables
 , aardvark-dns
 , netavark
+, passt
 }:
 
 let
@@ -36,6 +37,7 @@ let
     ] ++ lib.optionals stdenv.isLinux [
       aardvark-dns
       netavark
+      passt
     ];
   };
 
