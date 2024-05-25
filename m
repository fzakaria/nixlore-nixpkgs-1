From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libdvdnav_4_2_1: disable binary stripping during make install
Date: Sat, 25 May 2024 05:58:40 +0000
Message-ID: <314507.patch.d865ebfd5b58@nixpkgs.nixlore.dev>
In-Reply-To: <314507@nixpkgs.nixlore.dev>
References: <314507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314507/commits/d865ebfd5b58372fafebf6c485e57caf5aa5d4fa
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdvdnav/4.2.1.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libdvdnav/4.2.1.nix b/pkgs/development/libraries/libdvdnav/4.2.1.nix
index 50a2f5d95905..eccdb68b2814 100644
--- a/pkgs/development/libraries/libdvdnav/4.2.1.nix
+++ b/pkgs/development/libraries/libdvdnav/4.2.1.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--cc=${stdenv.cc.targetPrefix}cc"
+    # Let's strip the binaries ourselves,
+    # as unprefixed `strip` command is not available during cross compilation.
+    "--disable-strip"
   ];
 
   preConfigure = ''
