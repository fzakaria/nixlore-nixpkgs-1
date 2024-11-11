From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: always pass in libcxx search path to libcxxClang
Date: Mon, 11 Nov 2024 20:39:28 +0000
Message-ID: <355270.patch.b942268927eb@nixpkgs.nixlore.dev>
In-Reply-To: <355270@nixpkgs.nixlore.dev>
References: <355270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355270/commits/b942268927eb6e245487e2b685ceb80eb7842a24
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables libcxxClang's clang++ to be used in a shell on non-Darwin
platforms too.
---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index d9174df31a2a..732275b5424b 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -625,7 +625,7 @@ stdenvNoCC.mkDerivation {
     '' + ''
       echo "$ccLDFlags" >> $out/nix-support/cc-ldflags
       echo "$ccCFlags" >> $out/nix-support/cc-cflags
-    '' + optionalString (targetPlatform.isDarwin && (libcxx != null) && (cc.isClang or false)) ''
+    '' + optionalString ((libcxx != null) && (cc.isClang or false)) ''
       echo " -L${libcxx_solib}" >> $out/nix-support/cc-ldflags
     ''
 
