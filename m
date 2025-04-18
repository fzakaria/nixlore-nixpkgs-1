From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.wikidiff2: init at 1.14.1
Date: Fri, 18 Apr 2025 22:31:47 +0000
Message-ID: <399874.patch.f86ce3b32897@nixpkgs.nixlore.dev>
In-Reply-To: <399874@nixpkgs.nixlore.dev>
References: <399874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399874/commits/f86ce3b328972c41e911ba194a7eaa47ef10b970
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/wikidiff2/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/php-packages/wikidiff2/default.nix

diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
new file mode 100644
index 000000000000..cfef9cecbd17
--- /dev/null
+++ b/pkgs/development/php-packages/wikidiff2/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPecl,
+  fetchFromGitHub,
+  pkg-config,
+  libthai,
+}:
+
+buildPecl rec {
+  pname = "wikidiff2";
+  version = "1.14.1";
+
+  src = fetchFromGitHub {
+    owner = "wikimedia";
+    repo = "mediawiki-php-wikidiff2";
+    tag = version;
+    hash = "sha256-UTOfLXv2QWdjThxfrPQDLB8Mqo4js6LzOKXePivdp9k=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libthai ];
+
+  meta = {
+    description = "PHP extension which formats changes between two input texts, producing HTML or JSON.";
+    license = lib.licenses.gpl2;
+    homepage = "https://www.mediawiki.org/wiki/Wikidiff2";
+    maintainers = with lib.maintainers; [ georgyo ];
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index ea7031d03df8..e126070a5854 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -403,6 +403,8 @@ lib.makeScope pkgs.newScope (
 
         vld = callPackage ../development/php-packages/vld { };
 
+        wikidiff2 = callPackage ../development/php-packages/wikidiff2 { };
+
         xdebug = callPackage ../development/php-packages/xdebug { };
 
         yaml = callPackage ../development/php-packages/yaml { };
