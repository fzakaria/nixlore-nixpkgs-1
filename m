From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpspy: init at 0.6.0
Date: Wed, 29 Nov 2023 08:48:39 +0000
Message-ID: <270861.patch.40a5a965271d@nixpkgs.nixlore.dev>
In-Reply-To: <270861@nixpkgs.nixlore.dev>
References: <270861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270861/commits/40a5a965271d6c405156c1fd49b124b65dadae32
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phpspy/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/php-packages/phpspy/default.nix

diff --git a/pkgs/development/php-packages/phpspy/default.nix b/pkgs/development/php-packages/phpspy/default.nix
new file mode 100644
index 000000000000..4ae9f22c1a10
--- /dev/null
+++ b/pkgs/development/php-packages/phpspy/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, php
+, testers
+, phpPackages
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phpspy";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "adsr";
+    repo = "phpspy";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iQOeZLHRc5yUgXc6xz52t/6oc07eZfH5ZgzSdJBcaak=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ php.unwrapped ];
+
+  env.USE_ZEND = 1;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp phpspy $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    version = "v${finalAttrs.version}";
+    package = phpPackages.phpspy;
+    command = "phpspy -v";
+  };
+
+  meta = with lib; {
+    description = "Low-overhead sampling profiler for PHP";
+    homepage = "https://github.com/adsr/phpspy";
+    license = licenses.mit;
+    mainProgram = "phpspy";
+    maintainers = with maintainers; [ gaelreyrol ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index a6c8905132c6..cda91b8c627b 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -208,6 +208,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     phpmd = callPackage ../development/php-packages/phpmd { };
 
+    phpspy = callPackage ../development/php-packages/phpspy { };
+
     phpstan = callPackage ../development/php-packages/phpstan { };
 
     psalm = callPackage ../development/php-packages/psalm { };
