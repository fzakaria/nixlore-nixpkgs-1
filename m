From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiodbc: disable libodbc
Date: Thu, 13 Feb 2025 14:12:33 +0000
Message-ID: <381767.patch.af221d3cc83c@nixpkgs.nixlore.dev>
In-Reply-To: <381767@nixpkgs.nixlore.dev>
References: <381767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381767/commits/af221d3cc83ceab8d9ae0e59fa251cd7b79036db
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable creation of broken libodbc symlink.

Closes: #381423
---
 pkgs/development/libraries/libiodbc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
index fea90d439c24..fcf1cdec33b3 100644
--- a/pkgs/development/libraries/libiodbc/default.nix
+++ b/pkgs/development/libraries/libiodbc/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OJizLQeWE2D28s822zYDa3GaIw5HZGklioDzIkPoRfo=";
   };
 
+  configureFlags = [
+    "--disable-libodbc"
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals useGTK [ gtk2 ] ++ lib.optional stdenv.hostPlatform.isDarwin Carbon;
 
