From: "Zaripov Kamil" <zaripov-kamil@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: add procps as nativeCheckInputs, required for 'pgrep'
Date: Thu, 07 Dec 2023 18:27:08 +0000
Message-ID: <272736.patch.5c56def9dfa7@nixpkgs.nixlore.dev>
In-Reply-To: <272736@nixpkgs.nixlore.dev>
References: <272736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272736/commits/5c56def9dfa780bcc2aa8514e4dddd7afed7b90c
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv does not provide procps on linux platform, so it is required to
define this package explicitly.
---
 pkgs/servers/nosql/redis/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index c3ac0ebbf969..b566adcfbf91 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, lua, jemalloc, pkg-config, nixosTests
-, tcl, which, ps, getconf
+, tcl, which, ps, getconf, procps
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
 # dependency ordering is broken at the moment when building with openssl
 , tlsSupport ? !stdenv.hostPlatform.isStatic, openssl
@@ -52,7 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   # darwin currently lacks a pure `pgrep` which is extensively used here
   doCheck = !stdenv.isDarwin;
-  nativeCheckInputs = [ which tcl ps ] ++ lib.optionals stdenv.hostPlatform.isStatic [ getconf ];
+  nativeCheckInputs =
+    [ which tcl ps ]
+    ++
+    lib.optionals stdenv.buildPlatform.isLinux [ procps ]
+    ++
+    lib.optionals stdenv.hostPlatform.isStatic [ getconf ];
   checkPhase = ''
     runHook preCheck
 
