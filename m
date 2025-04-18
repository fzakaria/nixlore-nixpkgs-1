From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.luasandbox: init at 4.1.2
Date: Fri, 18 Apr 2025 22:38:03 +0000
Message-ID: <399876.patch.a0a5d1272d60@nixpkgs.nixlore.dev>
In-Reply-To: <399876@nixpkgs.nixlore.dev>
References: <399876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399876/commits/a0a5d1272d60076dd6169a4f8b96ff53373f03bc
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/luasandbox/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/php-packages/luasandbox/default.nix

diff --git a/pkgs/development/php-packages/luasandbox/default.nix b/pkgs/development/php-packages/luasandbox/default.nix
new file mode 100644
index 000000000000..e15101c474d7
--- /dev/null
+++ b/pkgs/development/php-packages/luasandbox/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPecl,
+  fetchFromGitHub,
+  pkg-config,
+  lua51Packages,
+}:
+
+buildPecl rec {
+  pname = "luasandbox";
+  version = "4.1.2";
+
+  src = fetchFromGitHub {
+    owner = "wikimedia";
+    repo = "mediawiki-php-luasandbox";
+    tag = version;
+    hash = "sha256-HWObytoHBvxF9+QC62yJfi6MuHOOXFbSNkhuz5zWPCY=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ lua51Packages.lua ];
+
+  meta = {
+    description = "extension for PHP 7 and PHP 8 to allow safely running untrusted Lua 5.1 code from within PHP";
+    license = lib.licenses.mit;
+    homepage = "https://www.mediawiki.org/wiki/LuaSandbox";
+    maintainers = with lib.maintainers; [ georgyo ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index ea7031d03df8..8f2751660bdb 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -312,6 +312,8 @@ lib.makeScope pkgs.newScope (
 
         ioncube-loader = callPackage ../development/php-packages/ioncube-loader { };
 
+        luasandbox = callPackage ../development/php-packages/luasandbox { };
+
         mailparse = callPackage ../development/php-packages/mailparse { };
 
         maxminddb = callPackage ../development/php-packages/maxminddb { };
