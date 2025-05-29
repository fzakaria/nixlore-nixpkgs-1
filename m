From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 05:17:40 +0000
Message-ID: <411966.patch.6ca1ec94f5d6@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966/commits/6ca1ec94f5d6d7d976f5c1f9f02b390a160e6cdc
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 6569b69d56c7..b88bc67e6c77 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -49,6 +49,12 @@ let
       stdenvNoCC,
       testers,
 
+      # Block size
+      # Changing the block size will break on-disk database compatibility. See:
+      # https://www.postgresql.org/docs/current/install-make.html#CONFIGURE-OPTION-WITH-BLOCKSIZE
+      withBlocksize ? null,
+      withWalBlocksize ? null,
+
       # bonjour
       bonjourSupport ? false,
 
@@ -318,6 +324,8 @@ let
           (if stdenv.hostPlatform.isFreeBSD then "--with-uuid=bsd" else "--with-uuid=e2fs")
           (withFeature perlSupport "perl")
         ]
+        ++ lib.optionals (withBlocksize != null) [ "--with-blocksize=${toString withBlocksize}" ]
+        ++ lib.optionals (withWalBlocksize != null) [ "--with-wal-blocksize=${toString withWalBlocksize}" ]
         ++ lib.optionals lz4Enabled [ "--with-lz4" ]
         ++ lib.optionals zstdEnabled [ "--with-zstd" ]
         ++ lib.optionals gssSupport [ "--with-gssapi" ]
@@ -501,7 +509,11 @@ let
           !(stdenv'.hostPlatform.isDarwin)
         &&
           # Regression tests currently fail in pkgsMusl because of a difference in EXPLAIN output.
-          !(stdenv'.hostPlatform.isMusl);
+          !(stdenv'.hostPlatform.isMusl)
+        &&
+          # Modifying block sizes is expected to break regression tests.
+          # https://www.postgresql.org/message-id/E1TJOeZ-000717-Lg%40wrigleys.postgresql.org
+          (withBlocksize == null && withWalBlocksize == null);
       installCheckTarget = "check-world";
 
       passthru =
