From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] lib25519: checkpoint for successful cross-compile
Date: Thu, 13 Jun 2024 17:37:45 +0000
Message-ID: <319618.patch.d3c88b5156e0@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/d3c88b5156e03e6b6ee78e29232c7e1fadfa59fb
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index c647c0c156b4..16a4a9152143 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -24,10 +24,16 @@ stdenv.mkDerivation (prev: {
     $out/bin/lib25519-test
   '';
 
-  # NOTE: librandombytes uses a custom Python `./configure`: it does not expect standard
+  # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
   configurePlatforms = [ ];
 
+  configurePhase = ''
+       runHook preConfigure
+    pwd; ./configure --host=arm64
+       runHook postConfigure
+  '';
+
   # NOTE: the librandombytes library has required specific CFLAGS defined:
   # https://randombytes.cr.yp.to/librandombytes-20240318/compilers/default.html
   # - `-Qunused-arguments` suppress clang warning
