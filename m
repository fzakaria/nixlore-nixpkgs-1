From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdnet: fix cross build
Date: Thu, 02 Jan 2025 17:50:35 +0000
Message-ID: <370316.patch.422d5e9e28aa@nixpkgs.nixlore.dev>
In-Reply-To: <370316@nixpkgs.nixlore.dev>
References: <370316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370316/commits/422d5e9e28aa59cbbd8233c5111faed644908f54
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdnet/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdnet/package.nix b/pkgs/by-name/li/libdnet/package.nix
index 58112ea2c2fd..f4216bc5f377 100644
--- a/pkgs/by-name/li/libdnet/package.nix
+++ b/pkgs/by-name/li/libdnet/package.nix
@@ -26,9 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     automake
     autoconf
     pkg-config
+  ];
+  buildInputs = [
     check
+    libtool
   ];
-  buildInputs = [ libtool ];
 
   # .so endings are missing (quick and dirty fix)
   postInstall = ''
