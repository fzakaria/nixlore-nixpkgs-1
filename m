From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brigand: remove
Date: Wed, 30 Apr 2025 09:00:04 +0000
Message-ID: <403000.patch.e3cbcd67a72a@nixpkgs.nixlore.dev>
In-Reply-To: <403000@nixpkgs.nixlore.dev>
References: <403000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403000/commits/e3cbcd67a72a9ff18b5f7e09e43847f2275cce1c
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project hasn't had a release in three years, and I (pmiddend)
don't want to maintain the nixpkgs package anymore, and it fails on
-darwin.
---
 pkgs/by-name/br/brigand/package.nix | 31 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/br/brigand/package.nix

diff --git a/pkgs/by-name/br/brigand/package.nix b/pkgs/by-name/br/brigand/package.nix
deleted file mode 100644
index d1cdee16f2e1..000000000000
--- a/pkgs/by-name/br/brigand/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation {
-  pname = "brigand";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "edouarda";
-    repo = "brigand";
-    rev = "4db9f665b4ece31b51aaf35b499b2c8e5811efa3";
-    sha256 = "14b8r3s24zq0l3addy3irzxs5cyqn3763y5s310lmzzswgj1v7r4";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    description = "Instant compile time C++ 11 metaprogramming library";
-    longDescription = ''
-      Brigand is a light-weight, fully functional, instant-compile time C++ 11 meta-programming library.
-      Everything you were doing with Boost.MPL can be done with Brigand. And if that's not the case, open an issue!'';
-    homepage = "https://github.com/edouarda/brigand";
-    license = licenses.boost;
-    maintainers = with maintainers; [ pmiddend ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88f642fd6f50..b7835517fccb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -355,6 +355,7 @@ mapAliases {
   bpb = throw "bpb has been removed as it is unmaintained and not compatible with recent Rust versions"; # Added 2024-04-30
   bpftool = throw "'bpftool' has been renamed to/replaced by 'bpftools'"; # Converted to throw 2024-10-17
   brasero-original = lib.warnOnInstantiate "Use 'brasero-unwrapped' instead of 'brasero-original'" brasero-unwrapped; # Added 2024-09-29
+  bridgand = throw "'brigand' has been removed due to being unmaintained"; # Added 2025-04-30
   bs-platform = throw "'bs-platform' was removed as it was broken, development ended and 'melange' has superseded it"; # Added 2024-07-29
   buf-language-server = throw "'buf-language-server' was removed as its development has moved to the 'buf' package"; # Added 2024-11-15
 
