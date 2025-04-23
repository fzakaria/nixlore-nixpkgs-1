From: "poly" <84731064+poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] telepathy-logger: fix build
Date: Wed, 23 Apr 2025 15:16:35 +0000
Message-ID: <401149.patch.5a6652af351a@nixpkgs.nixlore.dev>
In-Reply-To: <401149@nixpkgs.nixlore.dev>
References: <401149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401149/commits/5a6652af351a2ef61dc010d7fd67dccf05dbf945
X-GitHub-Login: GrimmTheShrimp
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
