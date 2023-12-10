From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urlview: fix build with clang 16
Date: Sun, 10 Dec 2023 20:04:59 +0000
Message-ID: <273406.patch.6fd4de2d0016@nixpkgs.nixlore.dev>
In-Reply-To: <273406@nixpkgs.nixlore.dev>
References: <273406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273406/commits/6fd4de2d00168cfe0427427ce1c43898bbeae43b
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/urlview/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/misc/urlview/default.nix b/pkgs/applications/misc/urlview/default.nix
index 2eca4cfccb31..5765a814f071 100644
--- a/pkgs/applications/misc/urlview/default.nix
+++ b/pkgs/applications/misc/urlview/default.nix
@@ -16,6 +16,17 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ ncurses ];
 
+  # urlview appears to be unmaintained
+  # https://salsa.debian.org/debian/urlview/-/commit/4ad7d236c745b665db1d2fd07ce5ffc1748e4240
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-implicit-function-declaration"
+      "-Wno-parentheses"
+      "-Wno-pointer-sign"
+      "-Wno-unknown-escape-sequence"
+    ];
+  };
+
   preAutoreconf = ''
     touch NEWS
   '';
