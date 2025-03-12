From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig: remove SystemVersion.plist from Darwin __impureHostDeps
Date: Wed, 12 Mar 2025 01:43:00 +0000
Message-ID: <389137.patch.82493b30a075@nixpkgs.nixlore.dev>
In-Reply-To: <389137@nixpkgs.nixlore.dev>
References: <389137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389137/commits/82493b30a07543680635a18c94a0dfaee7c86af9
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The default Nix sandbox profile already allows access to
SystemVersion.plist][1]. Drop it from `__impureHostDeps` as this is
redundant.

[1]: https://github.com/NixOS/nix/blob/cacab33f0df21c2ea54d553d75872bcf50717269/src/libstore/unix/build/sandbox-defaults.sb#L39-L42
---
 pkgs/development/compilers/zig/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index ddef3c1ef5b2..707d3070e451 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
   # OSVersionDetectionFail when the sandbox is enabled.
   __impureHostDeps = lib.optionals stdenv.hostPlatform.isDarwin [
     "/System/Library/CoreServices/.SystemVersionPlatform.plist"
-    "/System/Library/CoreServices/SystemVersion.plist"
   ];
 
   preBuild = ''
