From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] php.extensions.imap: Fetch from PECL
Date: Fri, 05 Jul 2024 14:37:48 +0000
Message-ID: <324831.patch.a15c71f68481@nixpkgs.nixlore.dev>
In-Reply-To: <324831@nixpkgs.nixlore.dev>
References: <324831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324831/commits/a15c71f68481c48a458f06e8c65aefef521c3b59
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP 8.4 will remove it from tree:

https://github.com/php/php-src/commit/987417e2e081fbead4967088fd55aece3c62ce96

Keeping in-tree versions for PHP < 8.3 since the PECL version does not build there.
---
 .../development/php-packages/imap/default.nix | 60 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  5 ++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/php-packages/imap/default.nix

diff --git a/pkgs/development/php-packages/imap/default.nix b/pkgs/development/php-packages/imap/default.nix
new file mode 100644
index 000000000000..208130e95158
--- /dev/null
+++ b/pkgs/development/php-packages/imap/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPecl,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  libkrb5,
+  openssl,
+  pam,
+  pcre2,
+  pkg-config,
+  uwimap,
+}:
+
+let
+  version = "1.0.2";
+in
+buildPecl {
+  inherit version;
+  pname = "imap";
+
+  src = fetchFromGitHub {
+    owner = "php";
+    repo = "pecl-mail-imap";
+    rev = version;
+    hash = "sha256-QVeimxm3rfWMvMpSgadhMKd24yPdDGVuhXIOs8668do=";
+  };
+
+  patches = [
+    # Fix compilation with PHP 8.4.
+    (fetchpatch {
+      url = "https://github.com/php/pecl-mail-imap/commit/4fc9970a29c205ec328f36edc8c119c158129324.patch";
+      hash = "sha256-MxEaEe4YVeP7W5gDSNJb0thwAhxDj/yRr3qvjlJjRL4=";
+    })
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    uwimap
+    openssl
+    pam
+    pcre2
+    libkrb5
+  ];
+
+  configureFlags = [
+    "--with-imap=${uwimap}"
+    "--with-imap-ssl"
+    "--with-kerberos"
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "PHP extension for checking the spelling of a word";
+    homepage = "https://pecl.php.net/package/imap";
+    license = licenses.php301;
+    maintainers = teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index bd294688cde6..1c4903915b37 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -265,6 +265,9 @@ in {
 
     imagick = callPackage ../development/php-packages/imagick { };
 
+    # Shadowed by built-in version on PHP < 8.3.
+    imap = callPackage ../development/php-packages/imap { };
+
     inotify = callPackage ../development/php-packages/inotify { };
 
     ioncube-loader = callPackage ../development/php-packages/ioncube-loader { };
@@ -453,6 +456,8 @@ in {
           name = "imap";
           buildInputs = [ uwimap openssl pam pcre2 libkrb5 ];
           configureFlags = [ "--with-imap=${uwimap}" "--with-imap-ssl" "--with-kerberos" ];
+          # Using version from PECL on new PHP versions.
+          enable = lib.versionOlder php.version "8.3";
         }
         {
           name = "intl";
