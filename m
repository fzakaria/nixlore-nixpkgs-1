From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] postgresql: fix cross for FreeBSD
Date: Thu, 20 Mar 2025 20:36:41 +0000
Message-ID: <391655.patch.247053e4accc@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/247053e4accc2dc396b64b815411e65ef1bd68d9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix dependencies (uuid and locale)
- Add the --export-dynamic flag - it is applicable for all
  autotools-based cross configurations starting with v16.
---
 pkgs/servers/sql/postgresql/generic.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index ca157411536e..1e363319b792 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -19,6 +19,7 @@ let
 
       # runtime dependencies
       darwin,
+      freebsd,
       glibc,
       libuuid,
       libxml2,
@@ -38,6 +39,7 @@ let
       makeWrapper,
       pkg-config,
       removeReferencesTo,
+      buildPackages,
 
       # passthru
       buildEnv,
@@ -265,7 +267,7 @@ let
           "--with-system-tzdata=${tzdata}/share/zoneinfo"
           "--enable-debug"
           (lib.optionalString systemdSupport "--with-systemd")
-          "--with-uuid=e2fs"
+          (if stdenv.hostPlatform.isFreeBSD then "--with-uuid=bsd" else "--with-uuid=e2fs")
         ]
         ++ lib.optionals lz4Enabled [ "--with-lz4" ]
         ++ lib.optionals zstdEnabled [ "--with-zstd" ]
@@ -277,6 +279,18 @@ let
         ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16" && olderThan "18") [
           "LDFLAGS_EX_BE=-Wl,-export_dynamic"
         ]
+        # some version of this flag is required in all cross configurations
+        # since it cannot be automatically detected
+        ++
+          lib.optionals
+            (
+              (!stdenv'.hostPlatform.isDarwin)
+              && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform))
+              && atLeast "16"
+            )
+            [
+              "LDFLAGS_EX_BE=-Wl,--export-dynamic"
+            ]
         ++ lib.optionals (atLeast "17" && !perlSupport) [ "--without-perl" ]
         ++ lib.optionals ldapSupport [ "--with-ldap" ]
         ++ lib.optionals tclSupport [ "--with-tcl" ]
@@ -304,7 +318,12 @@ let
 
           (replaceVars ./patches/locale-binary-path.patch {
             locale = "${
-              if stdenv.hostPlatform.isDarwin then darwin.adv_cmds else lib.getBin stdenv.cc.libc
+              if stdenv.hostPlatform.isDarwin then
+                darwin.adv_cmds
+              else if stdenv.hostPlatform.isFreeBSD then
+                freebsd.locale
+              else
+                lib.getBin stdenv.cc.libc
             }/bin/locale";
           })
         ]
