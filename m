From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] termcap: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 21:43:25 +0000
Message-ID: <336172.patch.5ec99508fa67@nixpkgs.nixlore.dev>
In-Reply-To: <336172@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172/commits/5ec99508fa6765731b18e1c609cd74576f4b07cf
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termcap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termcap/package.nix b/pkgs/by-name/te/termcap/package.nix
index 6382ade90ea7..9a91ead85985 100644
--- a/pkgs/by-name/te/termcap/package.nix
+++ b/pkgs/by-name/te/termcap/package.nix
@@ -46,8 +46,8 @@ stdenv.mkDerivation rec {
   postInstall = lib.optionalString (!enableStatic) ''
     rm $out/lib/libtermcap.a
   '' + lib.optionalString enableShared (let
-    libName = "lib${pname}${stdenv.hostPlatform.extensions.sharedLibrary}";
-    impLibName = "lib${pname}.dll.a";
+    libName = "libtermcap${stdenv.hostPlatform.extensions.sharedLibrary}";
+    impLibName = "libtermcap.dll.a";
     winImpLib = lib.optionalString stdenv.hostPlatform.isWindows
       "-Wl,--out-implib,${impLibName}";
   in ''
