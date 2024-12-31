From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goocanvas2: fix build with gcc-14
Date: Tue, 31 Dec 2024 12:56:31 +0000
Message-ID: <369658.patch.e35e8dadd258@nixpkgs.nixlore.dev>
In-Reply-To: <369658@nixpkgs.nixlore.dev>
References: <369658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369658/commits/e35e8dadd258b0554c302626f0beb47d1e0d7837
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/goocanvas/2.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/goocanvas/2.x.nix b/pkgs/development/libraries/goocanvas/2.x.nix
index 9d0007b1ff28..d1df5e0da650 100644
--- a/pkgs/development/libraries/goocanvas/2.x.nix
+++ b/pkgs/development/libraries/goocanvas/2.x.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
     glib
   ];
 
+  # Required for gcc-14 builds
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   configureFlags = [
     "--disable-python"
   ];
