From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] ncurses: disable fortify under Cygwin
Date: Thu, 07 Nov 2024 04:29:29 +0000
Message-ID: <354137.patch.8b47da26c809@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/8b47da26c80999a4ac32cb47427cc5cf2ffd8b02
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 0ee09d2416cd..8dc98c70bdb8 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -99,6 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
     CFLAGS=-D_XOPEN_SOURCE_EXTENDED
   '';
 
+  # Fortify currently breaks under the nixpkgs' Cygwin with errors such as:
+  #     two or more data types in declaration specifiers
+  #     conflicting types for 'read'
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isCygwin [ "fortify" ];
+
   enableParallelBuilding = true;
 
   doCheck = false;
