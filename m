From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpq: fix pg_config --libdir
Date: Sat, 15 Feb 2025 18:09:53 +0000
Message-ID: <382380.patch.4b1914205359@nixpkgs.nixlore.dev>
In-Reply-To: <382380@nixpkgs.nixlore.dev>
References: <382380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382380/commits/4b1914205359b77f48cc6d50ab5cfcd7de06c618
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the same reasoning as for postgresql's pg_config, we need to make
adjustments to libpq's variant. Otherwise it would not return the
correct LIBDIR, pointing at the -dev output instead of -out.
---
 pkgs/servers/sql/postgresql/libpq.nix | 15 +++++++++++++++
 pkgs/top-level/php-packages.nix       |  2 --
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 0c064e45cf99..59e7bfd8dba0 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -12,6 +12,7 @@
   # build dependencies
   bison,
   flex,
+  makeWrapper,
   perl,
   pkg-config,
 
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     bison
     flex
+    makeWrapper
     perl
     pkg-config
   ];
@@ -111,7 +113,20 @@ stdenv.mkDerivation (finalAttrs: {
     make -C src/interfaces/libpq install
     make -C src/port install
 
+    # Pretend pg_config is located in $out/bin to return correct paths, but
+    # actually have it in -dev to avoid pulling in all other outputs.
     moveToOutput bin/pg_config "$dev"
+    wrapProgram "$dev/bin/pg_config" --argv0 "$out/bin/pg_config"
+
+    # To prevent a "pg_config: could not find own program executable" error, we fake
+    # pg_config in the default output.
+    mkdir -p "$out/bin"
+    cat << EOF > "$out/bin/pg_config" && chmod +x "$out/bin/pg_config"
+    #!${stdenv.shell}
+    echo The real pg_config can be found in the -dev output.
+    exit 1
+    EOF
+
     moveToOutput "lib/*.a" "$dev"
 
     rm -rfv $out/share
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 978c42a0d305..8f3add1a34f0 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -636,7 +636,6 @@ lib.makeScope pkgs.newScope (
               {
                 name = "pdo_pgsql";
                 internalDeps = [ php.extensions.pdo ];
-                buildInputs = [ libpq ];
                 configureFlags = [ "--with-pdo-pgsql=${lib.getDev libpq}" ];
                 doCheck = false;
               }
@@ -651,7 +650,6 @@ lib.makeScope pkgs.newScope (
                 name = "pgsql";
                 buildInputs = [
                   pcre2
-                  libpq
                 ];
                 configureFlags = [ "--with-pgsql=${lib.getDev libpq}" ];
                 doCheck = false;
