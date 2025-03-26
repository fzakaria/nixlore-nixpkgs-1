From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] teleport: mark broken on x86_64-darwin
Date: Wed, 26 Mar 2025 21:09:00 +0000
Message-ID: <393510.patch.b1c6b3a611e1@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/b1c6b3a611e1d31f7dfd3ba376314f591e2aba80
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to problems building the rdpclient on this platform.
See https://github.com/NixOS/nixpkgs/pull/387339#issuecomment-2745420435
---
 pkgs/servers/teleport/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index f8d7c6bda924..1e177ba2c856 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -261,6 +261,9 @@ buildGoModule rec {
     platforms = platforms.unix;
     # go-libfido2 is broken on platforms with less than 64-bit because it defines an array
     # which occupies more than 31 bits of address space.
-    broken = stdenv.hostPlatform.parsed.cpu.bits < 64;
+    # For x86_64-darwin, see See https://github.com/NixOS/nixpkgs/pull/387339#issuecomment-2745420435
+    broken =
+      stdenv.hostPlatform.parsed.cpu.bits < 64
+      || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
   };
 }
