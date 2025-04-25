From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstemmer: Fix build without "pic" hardening
Date: Fri, 25 Apr 2025 04:55:36 +0000
Message-ID: <401632.patch.9afa87c8790e@nixpkgs.nixlore.dev>
In-Reply-To: <401632@nixpkgs.nixlore.dev>
References: <401632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401632/commits/9afa87c8790e693894034da9b1f507e1a23dc0a0
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without "pic", libstemmer.a is build as non-position-independent code,
which breaks packages that depends on being able to link it into a
shared library (e.g. pystemmer)
---
 pkgs/by-name/li/libstemmer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libstemmer/package.nix b/pkgs/by-name/li/libstemmer/package.nix
index 2df64013e2b6..06cb40eaf052 100644
--- a/pkgs/by-name/li/libstemmer/package.nix
+++ b/pkgs/by-name/li/libstemmer/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation rec {
         --replace './snowball' '${lib.getBin buildPackages.libstemmer}/bin/snowball'
     '';
 
+  # Ensures that libstemmer.a can be linked into a shared library for e.g. pystemmer
+  env.NIX_CFLAGS_COMPILE = "-fPIC";
+
   makeTarget = "libstemmer.a";
 
   installPhase = ''
