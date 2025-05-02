From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psqlodbc: fix cross
Date: Fri, 02 May 2025 18:22:01 +0000
Message-ID: <403706.patch.146c323a6a51@nixpkgs.nixlore.dev>
In-Reply-To: <403706@nixpkgs.nixlore.dev>
References: <403706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403706/commits/146c323a6a51c8b031bea454da8833414c320f11
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psqlodbc/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
index ac48d926e97c..9f86aabed1d4 100644
--- a/pkgs/by-name/ps/psqlodbc/package.nix
+++ b/pkgs/by-name/ps/psqlodbc/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
     autoreconfHook
   ];
 
+  strictDeps = true;
+
   passthru =
     {
       updateScript = nix-update-script { };
@@ -46,9 +48,13 @@ stdenv.mkDerivation rec {
       driver = "lib/psqlodbcw.so";
     };
 
-  configureFlags = [
-    "--with-libpq=${lib.getDev libpq}"
-  ] ++ lib.optional withLibiodbc "--with-iodbc=${libiodbc}";
+  configureFlags =
+    [
+      "CPPFLAGS=-DSQLCOLATTRIBUTE_SQLLEN" # needed for cross
+      "--with-libpq=${lib.getDev libpq}"
+    ]
+    ++ lib.optional withLibiodbc "--with-iodbc=${libiodbc}"
+    ++ lib.optional withUnixODBC "--with-unixodbc=${unixODBC}";
 
   meta = with lib; {
     homepage = "https://odbc.postgresql.org/";
