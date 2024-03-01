From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: remove the dev packages information when they are not needed
Date: Fri, 01 Mar 2024 09:44:17 +0000
Message-ID: <292508.patch.cfa0d14adf6b@nixpkgs.nixlore.dev>
In-Reply-To: <292508@nixpkgs.nixlore.dev>
References: <292508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292508/commits/cfa0d14adf6b32ec0dce4971dcccfbcb5019d0c3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Composer checks that all the requirements of the dev packages are met when
we run our final `composer update --lock` (even with `--no-dev`). This is
an issue because the dev packages can have additional requirements that are
not needed to run the production code.

Fixes the build of `php81Packages.php-codesniffer`
---
 pkgs/build-support/php/hooks/composer-install-hook.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/php/hooks/composer-install-hook.sh b/pkgs/build-support/php/hooks/composer-install-hook.sh
index a84a9e3aa862..e65da98f98d7 100644
--- a/pkgs/build-support/php/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/hooks/composer-install-hook.sh
@@ -89,6 +89,13 @@ composerInstallBuildHook() {
     # from the composer.json file.
     jq -r -c 'del(try .repositories[] | select(.type == "composer" or .type == "vcs"))' composer.json | sponge composer.json
 
+    # Drop the dev packages information when they are not needed
+    # It prevents the final `composer update` to check the requirements for them
+    if [[ "${composerNoDev}" == "1" ]]; then
+        jq -r -c 'del(."require-dev")' composer.json | sponge composer.json
+        jq -r -c '."packages-dev" = []' composer.lock | sponge composer.lock
+    fi
+
     # Configure composer to disable packagist and avoid using the network.
     composer config repo.packagist false
     # Configure composer to use the local repository.
