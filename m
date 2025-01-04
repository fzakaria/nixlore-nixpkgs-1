From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "unbound: fix cross-compilation (#370087)"
Date: Sat, 04 Jan 2025 14:25:26 +0000
Message-ID: <370866.patch.ab0eae0fb00a@nixpkgs.nixlore.dev>
In-Reply-To: <370866@nixpkgs.nixlore.dev>
References: <370866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370866/commits/ab0eae0fb00a64e1f0158bb01d1be6254a024e57
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a8f36e39dcd9ac6f76c9ca5a9856401fd322d464.

A similar change was already pushed to staging (see #364656).
---
 pkgs/by-name/un/unbound/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index f96caa1428da..1dc14e412297 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs =
     lib.optionals withMakeWrapper [ makeWrapper ]
     ++ lib.optionals withDNSTAP [ protobufc ]
-    ++ [ pkg-config flex bison ]
+    ++ [ pkg-config flex ]
     ++ lib.optionals withPythonModule [ swig ];
 
   buildInputs = [ openssl nettle expat libevent ]
@@ -121,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h
   '';
 
+  nativeCheckInputs = [ bison ];
+
   doCheck = true;
 
   postPatch = lib.optionalString withPythonModule ''
