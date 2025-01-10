From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpine: fix build with GCC 14
Date: Fri, 10 Jan 2025 23:29:50 +0000
Message-ID: <372785.patch.d16aaf05264f@nixpkgs.nixlore.dev>
In-Reply-To: <372785@nixpkgs.nixlore.dev>
References: <372785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372785/commits/d16aaf05264f6b0d6c89173d93f8e5dbee667164
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes NixOS/nixpkgs#372699.
---
 pkgs/by-name/al/alpine/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/al/alpine/package.nix b/pkgs/by-name/al/alpine/package.nix
index d2df962f8b58..4bd1dd91d1ab 100644
--- a/pkgs/by-name/al/alpine/package.nix
+++ b/pkgs/by-name/al/alpine/package.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
     "--with-c-client-target=slx"
   ];
 
+  # Fixes https://github.com/NixOS/nixpkgs/issues/372699
+  # See also https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1074804
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-incompatible-pointer-types" ];
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = with lib; {
