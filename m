From: "agj" <ale@agj.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php84Extensions.decimal: init at 1.5.0
Date: Sat, 01 Feb 2025 15:49:03 +0000
Message-ID: <378564.patch.70d55ff8b36e@nixpkgs.nixlore.dev>
In-Reply-To: <378564@nixpkgs.nixlore.dev>
References: <378564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378564/commits/70d55ff8b36e5f6023bc84fa429ec923e2dfc861
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo for this extension is not well tagged nor does it have a
changelog, so I didn't add links to it, but here it is:
https://github.com/php-decimal/php-decimal

Depends on the JSON extension, which was included in PHP starting from
version 8, so it's added if building for an older PHP. See:
https://www.php.net/manual/en/json.installation.php
---
 .../php-packages/decimal/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/php-packages/decimal/default.nix

diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
new file mode 100644
index 000000000000..806eb8f0e2d9
--- /dev/null
+++ b/pkgs/development/php-packages/decimal/default.nix
@@ -0,0 +1,28 @@
+{
+  buildPecl,
+  lib,
+  mpdecimal,
+  php,
+}:
+let
+  version = "1.5.0";
+in
+buildPecl {
+  pname = "decimal";
+
+  version = version;
+  sha256 = "it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";
+
+  internalDeps = lib.optional (lib.versionOlder php.version "8.0") php.extensions.json;
+  buildInputs = [ mpdecimal ];
+  configureFlags = [ "--with-libmpdec-path=${mpdecimal}" ];
+
+  meta = {
+    description = "Arbitrary-precision decimal arithmetic for PHP";
+    homepage = "https://php-decimal.github.io";
+    changelog = "https://pecl.php.net/package-changelog.php?package=decimal&release=${version}";
+    license = lib.licenses.mit;
+    broken = lib.versionOlder php.version "7.0";
+    maintainers = lib.teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 5dc84c34b3e0..7720444d3493 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -292,6 +292,8 @@ lib.makeScope pkgs.newScope (
           inherit (pkgs) darwin;
         };
 
+        decimal = callPackage ../development/php-packages/decimal { };
+
         ds = callPackage ../development/php-packages/ds { };
 
         event = callPackage ../development/php-packages/event { };
