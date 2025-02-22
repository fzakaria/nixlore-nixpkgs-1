From: "poly" <84731064+poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telepathy-logger: fix build
Date: Sat, 22 Feb 2025 16:24:54 +0000
Message-ID: <384284.patch.b917dbf3c147@nixpkgs.nixlore.dev>
In-Reply-To: <384284@nixpkgs.nixlore.dev>
References: <384284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384284/commits/b917dbf3c1477b9b50b4c0a6193f74b9568e1f0f
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepathy-logger/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/telepathy-logger/package.nix b/pkgs/by-name/te/telepathy-logger/package.nix
index e60aca4e8bf0..ff8d80cf311e 100644
--- a/pkgs/by-name/te/telepathy-logger/package.nix
+++ b/pkgs/by-name/te/telepathy-logger/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
       darwin.apple_sdk.frameworks.Foundation
     ];
 
+  env.CFLAGS = "-Wno-error=incompatible-pointer-types";
+
   configureFlags = [ "--enable-call" ];
 
   preFixup = ''
