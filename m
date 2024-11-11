From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adns: increase install_name space
Date: Mon, 11 Nov 2024 06:39:26 +0000
Message-ID: <355137.patch.c619ea015e18@nixpkgs.nixlore.dev>
In-Reply-To: <355137@nixpkgs.nixlore.dev>
References: <355137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355137/commits/c619ea015e18436d9fc836acebf8c7b60de2d0ca
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

link with -headerpad_max_install_names to fix link on x64 darwin
---
 pkgs/by-name/ad/adns/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adns/package.nix b/pkgs/by-name/ad/adns/package.nix
index eeb6c07bf11d..f62527dd878c 100644
--- a/pkgs/by-name/ad/adns/package.nix
+++ b/pkgs/by-name/ad/adns/package.nix
@@ -14,7 +14,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ gnum4 ];
 
-  configureFlags = lib.optional stdenv.hostPlatform.isStatic "--disable-dynamic";
+  configureFlags = []
+    ++ lib.optional stdenv.hostPlatform.isStatic "--disable-dynamic"
+    ++ lib.optional stdenv.hostPlatform.isDarwin "LDFLAGS=-headerpad_max_install_names";
+
 
   preConfigure =
     lib.optionalString stdenv.hostPlatform.isDarwin "sed -i -e 's|-Wl,-soname=$(SHLIBSONAME)||' configure";
