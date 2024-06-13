From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] testing without binfmt
Date: Thu, 13 Jun 2024 17:37:46 +0000
Message-ID: <319618.patch.c92315571643@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/c9231557164357467f1ee7b4c3c08479cbae52d1
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 16a4a9152143..2fa086d0a7a1 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -26,13 +26,13 @@ stdenv.mkDerivation (prev: {
 
   # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
-  configurePlatforms = [ ];
+  configurePlatforms = [ "host" ];
 
-  configurePhase = ''
-       runHook preConfigure
-    pwd; ./configure --host=arm64
-       runHook postConfigure
-  '';
+  # configurePhase = ''
+  #      runHook preConfigure
+  #   pwd; ./configure --host=arm64
+  #      runHook postConfigure
+  # '';
 
   # NOTE: the librandombytes library has required specific CFLAGS defined:
   # https://randombytes.cr.yp.to/librandombytes-20240318/compilers/default.html
