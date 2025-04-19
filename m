From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] php.extensions.excimer: init at 1.2.3
Date: Sat, 19 Apr 2025 17:01:57 +0000
Message-ID: <400125.patch.a9770bfd1621@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/a9770bfd16213ef57a78a700c4d08c8f140f2faf
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/excimer/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/php-packages/excimer/default.nix

diff --git a/pkgs/development/php-packages/excimer/default.nix b/pkgs/development/php-packages/excimer/default.nix
new file mode 100644
index 000000000000..18d74e90e8ef
--- /dev/null
+++ b/pkgs/development/php-packages/excimer/default.nix
@@ -0,0 +1,28 @@
+{
+  buildPecl,
+  lib,
+  fetchFromGitHub,
+}:
+
+let
+  version = "1.2.3";
+in
+buildPecl {
+  inherit version;
+  pname = "excimer";
+
+  src = fetchFromGitHub {
+    owner = "wikimedia";
+    repo = "mediawiki-php-excimer";
+    tag = version;
+    hash = "sha256-p1tnrrSiTtoin/QSQFeeiX0Di1wFD8CMTdLazOfjWKU=";
+  };
+
+  meta = {
+    changelog = "https://pecl.php.net/package-changelog.php?package=excimer&release=${version}";
+    description = "PHP extension that provides an interrupting timer and a low-overhead sampling profiler";
+    license = lib.licenses.asl20;
+    homepage = "https://mediawiki.org/wiki/Excimer";
+    maintainers = lib.teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index ea7031d03df8..84cd4b2370cc 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -297,6 +297,8 @@ lib.makeScope pkgs.newScope (
 
         event = callPackage ../development/php-packages/event { };
 
+        excimer = callPackage ../development/php-packages/excimer { };
+
         gnupg = callPackage ../development/php-packages/gnupg { };
 
         grpc = callPackage ../development/php-packages/grpc { };
