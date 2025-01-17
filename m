From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizip-ng: fix darwin build
Date: Fri, 17 Jan 2025 12:02:11 +0000
Message-ID: <374521.patch.055426762bba@nixpkgs.nixlore.dev>
In-Reply-To: <374521@nixpkgs.nixlore.dev>
References: <374521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374521/commits/055426762bbaf8d3a950610f20b96314efb6880f
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `error: ISO C++17 does not allow 'register' storage class specifier`

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/mi/minizip-ng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
index 6333665f09dd..01526a979245 100644
--- a/pkgs/by-name/mi/minizip-ng/package.nix
+++ b/pkgs/by-name/mi/minizip-ng/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
       "-DMZ_LIBCOMP=OFF"
     ];
 
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-register";
+
   postInstall = ''
     # make lib findable as libminizip-ng even if compat is enabled
     for ext in so dylib a ; do
