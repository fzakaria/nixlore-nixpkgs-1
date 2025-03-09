From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dovecot: 2.4.0 -> 2.4.2
Date: Sun, 09 Mar 2025 16:24:25 +0000
Message-ID: <388463.patch.5ef3ecfbd3e3@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463/commits/5ef3ecfbd3e3f7f79c2225ccf864150c30038502
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/generic.nix | 8 ++++++++
 pkgs/by-name/do/dovecot/package.nix | 4 ++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 7c766afcb231..9790ae58d6e6 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -24,6 +24,7 @@
   libsodium,
   libstemmer,
   cyrus_sasl,
+  pcre2,
   nixosTests,
   rpcsvc-proto,
   libtirpc,
@@ -73,6 +74,7 @@ stdenv.mkDerivation {
     libstemmer
     cyrus_sasl.dev
   ]
+  ++ lib.optional (lib.strings.versionAtLeast version "2.4") pcre2
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     systemd
     pam
@@ -94,6 +96,12 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  postConfigure = lib.optionalString (lib.strings.versionAtLeast version "2.4") ''
+    substituteInPlace src/lib-regex/Makefile --replace-fail \
+    "test_regex_DEPENDENCIES = libdregex.la \$(LIBPCRE_LIBS)" \
+    "test_regex_DEPENDENCIES = libdregex.la"
+  '';
+
   postPatch = ''
     sed -i -E \
       -e 's!/bin/sh\b!${stdenv.shell}!g' \
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 0d39368fd19b..97d4dad4bb00 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -1,7 +1,7 @@
 { callPackage }:
 callPackage ./generic.nix { } {
-  version = "2.4.0";
-  hash = "sha256-6Q5J+MMbCaUIJJpP7oYF+qZf4yCBm/ytryUkEmJT1a4=";
+  version = "2.4.2";
+  hash = "sha256-LNYuTSK5/ByAvThklzmVDw29o0+8PmJiT7aEImTpPG4=";
   patches = [
     # Fix loading extended modules.
     ./load-extended-modules.patch
