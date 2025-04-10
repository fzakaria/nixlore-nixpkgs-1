From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdcc: disable PIE hardening per upstream
Date: Thu, 10 Apr 2025 17:05:18 +0000
Message-ID: <397741.patch.9521ca73f528@nixpkgs.nixlore.dev>
In-Reply-To: <397741@nixpkgs.nixlore.dev>
References: <397741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397741/commits/9521ca73f5288d123a509c93d62b3f87ed69fae2
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdcc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/sdcc/package.nix b/pkgs/by-name/sd/sdcc/package.nix
index 0f707b27bad8..cc9e0512dcb4 100644
--- a/pkgs/by-name/sd/sdcc/package.nix
+++ b/pkgs/by-name/sd/sdcc/package.nix
@@ -80,6 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
     fi
   '';
 
+  # ${src}/support/cpp/gcc/Makefile.in states:
+  # We don't want to compile the compilers with -fPIE, it make PCH fail.
+  hardeningDisable = [ "pie" ];
+
   meta = {
     homepage = "https://sdcc.sourceforge.net/";
     description = "Small Device C Compiler";
