From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotop-c: restore the old binary name
Date: Fri, 09 May 2025 11:09:47 +0000
Message-ID: <405541.patch.8dcaa1bb44e7@nixpkgs.nixlore.dev>
In-Reply-To: <405541@nixpkgs.nixlore.dev>
References: <405541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405541/commits/8dcaa1bb44e73c6f2a95f7676da2d2469d77858f
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in 1c851f12e8e08008f9d314c61a77123e28e2722a is not compatible with the expected mainProgram and the
programs.iotop.package option.
---
 pkgs/by-name/io/iotop-c/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/iotop-c/package.nix b/pkgs/by-name/io/iotop-c/package.nix
index 3afe7dc65691..1c2b360d2bc0 100644
--- a/pkgs/by-name/io/iotop-c/package.nix
+++ b/pkgs/by-name/io/iotop-c/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ ncurses ];
 
   makeFlags = [
+    "TARGET=iotop-c"
     "PREFIX=${placeholder "out"}"
     "BINDIR=${placeholder "out"}/bin"
   ];
