From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: fix build with clang 16
Date: Thu, 16 Nov 2023 03:25:36 +0000
Message-ID: <267791.patch.31b0ba6846c2@nixpkgs.nixlore.dev>
In-Reply-To: <267791@nixpkgs.nixlore.dev>
References: <267791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267791/commits/31b0ba6846c2b251a80fbe3c6d1396a8bb99a18c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent a warning about using a GNU extension from being treated as an
error by clang.
---
 pkgs/servers/search/groonga/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index 7b7717828e17..fbf9f06cff72 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
        optional zlibSupport "--with-zlib"
     ++ optional lz4Support  "--with-lz4";
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # Prevent warning about using a GNU extension from being promoted to an error.
+    NIX_CFLAGS_COMPILE = "-Wno-error=gnu-folding-constant";
+  };
+
   doInstallCheck    = true;
   installCheckPhase = "$out/bin/groonga --version";
 
