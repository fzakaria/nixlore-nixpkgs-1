From: "Nikita Krasnov" <nikita.nikita.krasnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libe-book: fix cross-compilation
Date: Mon, 23 Jun 2025 21:54:55 +0000
Message-ID: <419393.patch.cd3c21eba6c0@nixpkgs.nixlore.dev>
In-Reply-To: <419393@nixpkgs.nixlore.dev>
References: <419393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419393/commits/cd3c21eba6c053b55713e61e7d6c6542fc22d608
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's been tested:

```
nix-build -I nixpkgs=channel:nixos-unstable -E 'let pkgs = import <nixpkgs> { }; in pkgs.callPackage ./pkgs/by-name/li/libe-book/package.nix { }'
```
```
nix-build -I nixpkgs=channel:nixos-unstable -E 'let pkgs = import <nixpkgs> { crossSystem = { config = "aarch64-unknown-linux-gnu"; }; }; in pkgs.callPackage ./pkgs/by-name/li/libe-book/package.nix { }'
```
```
nom-build -I nixpkgs=channel:nixos-unstable -E 'let pkgs = import <nixpkgs> { crossSystem = { config = "riscv64-linux"; }; }; in pkgs.callPackage ./pkgs/by-name/li/libe-book/package.nix { }'
```
---
 pkgs/by-name/li/libe-book/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libe-book/package.nix b/pkgs/by-name/li/libe-book/package.nix
index a0caf1528978..69724c9d5343 100644
--- a/pkgs/by-name/li/libe-book/package.nix
+++ b/pkgs/by-name/li/libe-book/package.nix
@@ -28,10 +28,13 @@ stdenv.mkDerivation rec {
       "TRUE, TRUE, &status)" \
       "true, true, &status)"
   '';
-  nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
+  nativeBuildInputs = [
+    pkg-config
     gperf
+  ];
+
+  buildInputs = [
     librevenge
     libxml2
     boost
