From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] postgresql: add selinuxSupport option
Date: Fri, 22 Nov 2024 19:46:00 +0000
Message-ID: <358238.patch.cb8a1c74f377@nixpkgs.nixlore.dev>
In-Reply-To: <358238@nixpkgs.nixlore.dev>
References: <358238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358238/commits/cb8a1c74f37765ab728d13a69a113d8b55651237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index a632b1ae8c7c..7af3df9fe03c 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -79,6 +79,10 @@ let
       , tclSupport ? false
       , tcl
 
+      # SELinux
+      , selinuxSupport ? false
+      , libselinux
+
       # Systemd
       , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs
       , systemdLibs
@@ -155,7 +159,8 @@ let
       ++ lib.optionals pamSupport [ linux-pam ]
       ++ lib.optionals perlSupport [ perl ]
       ++ lib.optionals ldapSupport [ openldap ]
-      ++ lib.optionals tclSupport [ tcl ];
+      ++ lib.optionals tclSupport [ tcl ]
+      ++ lib.optionals selinuxSupport [ libselinux ];
 
     nativeBuildInputs = [
       makeWrapper
@@ -199,7 +204,8 @@ let
       ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16") [ "LDFLAGS_EX_BE=-Wl,-export_dynamic" ]
       ++ lib.optionals (atLeast "17" && !perlSupport) [ "--without-perl" ]
       ++ lib.optionals ldapSupport [ "--with-ldap" ]
-      ++ lib.optionals tclSupport [ "--with-tcl" ];
+      ++ lib.optionals tclSupport [ "--with-tcl" ]
+      ++ lib.optionals selinuxSupport [ "--with-selinux" ];
 
     patches = [
       (if atLeast "16" then ./patches/relative-to-symlinks-16+.patch else ./patches/relative-to-symlinks.patch)
