From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] postgresql: disable unconditional plperl in versions before 17
Date: Fri, 28 Feb 2025 18:12:51 +0000
Message-ID: <385859.patch.1173e312e303@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859/commits/1173e312e303a4cfe3049d70f188d77493220228
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We accidentally enabled building plperl in versions before 17
unconditionally, which was not intended.

Happened in be8612e15a2849936faf954d46da0d29e3f2c24e.
---
 pkgs/servers/sql/postgresql/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 93a5b24aea76..1361c3f8559f 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -269,6 +269,7 @@ let
           "--enable-debug"
           (lib.optionalString systemdSupport "--with-systemd")
           (if stdenv.hostPlatform.isFreeBSD then "--with-uuid=bsd" else "--with-uuid=e2fs")
+          (withFeature perlSupport "perl")
         ]
         ++ lib.optionals lz4Enabled [ "--with-lz4" ]
         ++ lib.optionals zstdEnabled [ "--with-zstd" ]
@@ -292,7 +293,6 @@ let
             [
               "LDFLAGS_EX_BE=-Wl,--export-dynamic"
             ]
-        ++ lib.optionals (atLeast "17" && !perlSupport) [ "--without-perl" ]
         ++ lib.optionals ldapSupport [ "--with-ldap" ]
         ++ lib.optionals tclSupport [ "--with-tcl" ]
         ++ lib.optionals selinuxSupport [ "--with-selinux" ]
