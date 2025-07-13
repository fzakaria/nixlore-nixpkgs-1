From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2: add python3 for routel script
Date: Sun, 13 Jul 2025 13:42:05 +0000
Message-ID: <424834.patch.4ccdc6ca47c6@nixpkgs.nixlore.dev>
In-Reply-To: <424834@nixpkgs.nixlore.dev>
References: <424834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424834/commits/4ccdc6ca47c6564e3563ceeb9b1b9ae6243b77da
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #424803.
---
 pkgs/by-name/ip/iproute2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 0355f71c7c9a..e7659e248170 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -11,6 +11,7 @@
   elfutils,
   libmnl,
   libbpf,
+  python3,
   gitUpdater,
   pkgsStatic,
 }:
@@ -87,6 +88,7 @@ stdenv.mkDerivation rec {
       db
       iptables
       libmnl
+      python3
     ]
     # needed to uploaded bpf programs
     ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
