From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.krb5: fix build
Date: Sun, 13 Oct 2024 03:12:30 +0000
Message-ID: <348188.patch.73056028755c@nixpkgs.nixlore.dev>
In-Reply-To: <348188@nixpkgs.nixlore.dev>
References: <348188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348188/commits/73056028755cb9e482e7e0501a84789d7b3a728e
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kerberos/krb5.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index a384d49fed03..cf429432c447 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
   # stdenv will take care of overriding bindir, sbindir, etc. such that "out" contains the binaries.
   prefix = builtins.placeholder "lib";
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isStatic {
+    NIX_CFLAGS_COMPILE = "-fcommon";
+  };
+
   configureFlags = [
       "--localstatedir=/var/lib"
       (lib.withFeature withLdap "ldap")
