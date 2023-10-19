From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils-full: avoid pulling in bootstrap openssl
Date: Thu, 19 Oct 2023 14:28:31 +0000
Message-ID: <262082.patch.584b3ba09fec@nixpkgs.nixlore.dev>
In-Reply-To: <262082@nixpkgs.nixlore.dev>
References: <262082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262082/commits/584b3ba09fec13d96dcffae0bfe20aa6f059db87
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.coreutils is built with dependencies from the previous bootstrap
stage, because it is part of stdenv. If we override it to enable
openssl support, we also get openssl from that stage instead of
pkgs.openssl.

Workaround by not overriding coreutils, but doing callPackage
again.
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47b86d6cd467..11152a4fc72a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7239,7 +7239,11 @@ with pkgs;
   cpcfs = callPackage ../tools/filesystems/cpcfs { };
 
   coreutils =  callPackage ../tools/misc/coreutils { };
-  coreutils-full = coreutils.override { minimal = false; };
+
+  # The coreutils above are built with dependencies from
+  # bootstrapping. We cannot override it here, because that pulls in
+  # openssl from the previous stage as well.
+  coreutils-full = callPackage ../tools/misc/coreutils { minimal = false; };
   coreutils-prefixed = coreutils.override { withPrefix = true; singleBinary = false; };
 
   corkscrew = callPackage ../tools/networking/corkscrew { };
