From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php83.composerHooks.composerInstallHook: Added variable COMPOSER_MIRROR_PATH_REPOS='1'
Date: Mon, 23 Sep 2024 07:16:17 +0000
Message-ID: <343898.patch.473b815bc531@nixpkgs.nixlore.dev>
In-Reply-To: <343898@nixpkgs.nixlore.dev>
References: <343898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343898/commits/473b815bc5314c81a8f50be3bf6b9e082327cc01
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/builders/v1/hooks/composer-install-hook.sh              | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/php/builders/v1/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v1/hooks/composer-install-hook.sh
index 44e87d06d3a5..c5d41d8d01e9 100644
--- a/pkgs/build-support/php/builders/v1/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/builders/v1/hooks/composer-install-hook.sh
@@ -101,6 +101,8 @@ composerInstallInstallHook() {
 
     setComposeRootVersion
 
+    export COMPOSER_MIRROR_PATH_REPOS="1"
+
     # Finally, run `composer install` to install the dependencies and generate
     # the autoloader.
     composer \
