From: "Alex Auvolat" <alex@adnab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnbd: enable building with libublksrv on Linux + add myself as maintainer
Date: Tue, 24 Oct 2023 22:27:33 +0000
Message-ID: <263235.patch.3a1bf5496333@nixpkgs.nixlore.dev>
In-Reply-To: <263235@nixpkgs.nixlore.dev>
References: <263235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263235/commits/3a1bf5496333616015e171aedf9120f41f74a2fd
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nbdublk` program is now built and included in the `libnbd` package
---
 pkgs/development/libraries/libnbd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
index 31104b262af9..11dcc9f9443a 100644
--- a/pkgs/development/libraries/libnbd/default.nix
+++ b/pkgs/development/libraries/libnbd/default.nix
@@ -8,6 +8,8 @@
 , fuse
 , fuse3
 , gnutls
+, ubdsrv
+, liburing
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +32,8 @@ stdenv.mkDerivation rec {
     fuse3
     gnutls
     libxml2
-  ];
+  ]
+  ++ lib.optionals stdenv.isLinux [ ubdsrv liburing ];
 
   installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
 
@@ -53,7 +56,7 @@ stdenv.mkDerivation rec {
       - Shell (nbdsh) for command line and scripting.
     '';
     license = with licenses; lgpl21Plus;
-    maintainers = with maintainers; [ AndersonTorres humancalico ];
+    maintainers = with maintainers; [ AndersonTorres humancalico lx ];
     platforms = with platforms; linux;
   };
 }
