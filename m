From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-support/php: DRY improvements
Date: Sun, 22 Jun 2025 21:00:52 +0000
Message-ID: <419094.patch.7628af124b77@nixpkgs.nixlore.dev>
In-Reply-To: <419094@nixpkgs.nixlore.dev>
References: <419094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419094/commits/7628af124b7764fd7ec9c877e6b8c41da97d0f91
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../builders/v2/hooks/php-script-utils.bash   | 64 ++++++++-----------
 1 file changed, 26 insertions(+), 38 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
index 6061f06d7016..9c9651b6bd3e 100644
--- a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
@@ -18,28 +18,23 @@ setComposerEnvVariables() {
 checkComposerValidate() {
     command="composer validate --strict --quiet --no-interaction --no-check-all --no-check-lock"
     if ! $command; then
+        echo
+        echo -e "\e[31mERROR: composer files validation failed\e[0m"
+        echo
+        echo -e '\e[31mThe validation of the composer.json failed.\e[0m'
+        echo -e '\e[31mMake sure that the file composer.json is valid.\e[0m'
+        echo
+        echo -e '\e[31mTo address the issue efficiently, follow one of these steps:\e[0m'
+        echo -e '\e[31m  1. File an issue in the project'\''s issue tracker with detailed information, and apply any available remote patches as a temporary solution '\('with fetchpatch'\)'.\e[0m'
+        echo -e '\e[31m  2. If an immediate fix is needed or if reporting upstream isn'\''t suitable, develop a temporary local patch.\e[0m'
+        echo
+
         if [[ "${composerStrictValidation}" == "1" ]]; then
             echo
-            echo -e "\e[31mERROR: composer files validation failed\e[0m"
-            echo
-            echo -e '\e[31mThe validation of the composer.json failed.\e[0m'
-            echo -e '\e[31mMake sure that the file composer.json is valid.\e[0m'
-            echo
-            echo -e '\e[31mTo address the issue efficiently, follow one of these steps:\e[0m'
-            echo -e '\e[31m  1. File an issue in the project'\''s issue tracker with detailed information, and apply any available remote patches as a temporary solution '\('with fetchpatch'\)'.\e[0m'
-            echo -e '\e[31m  2. If an immediate fix is needed or if reporting upstream isn'\''t suitable, develop a temporary local patch.\e[0m'
+            echo -e '\e[33mThis check is blocking, set the attribute composerStrictValidation to false to make it not blocking.\e[0m'
             echo
             exit 1
         else
-            echo
-            echo -e "\e[33mWARNING: composer files validation failed\e[0m"
-            echo
-            echo -e '\e[33mThe validation of the composer.json failed.\e[0m'
-            echo -e '\e[33mMake sure that the file composer.json is valid.\e[0m'
-            echo
-            echo -e '\e[33mTo address the issue efficiently, follow one of these steps:\e[0m'
-            echo -e '\e[33m  1. File an issue in the project'\''s issue tracker with detailed information, and apply any available remote patches as a temporary solution with '\('with fetchpatch'\)'.\e[0m'
-            echo -e '\e[33m  2. If an immediate fix is needed or if reporting upstream isn'\''t suitable, develop a temporary local patch.\e[0m'
             echo
             echo -e '\e[33mThis check is not blocking, but it is recommended to fix the issue.\e[0m'
             echo
@@ -48,32 +43,25 @@ checkComposerValidate() {
 
     command="composer validate --strict --no-ansi --no-interaction --quiet --no-check-all --check-lock"
     if ! $command; then
+        echo
+        echo -e "\e[31mERROR: composer files validation failed\e[0m"
+        echo
+        echo -e '\e[31mThe validation of the composer.json and composer.lock failed.\e[0m'
+        echo -e '\e[31mMake sure that the file composer.lock is consistent with composer.json.\e[0m'
+        echo
+        echo -e '\e[31mThis often indicates an issue with the upstream project, which can typically be resolved by reporting the issue to the relevant project maintainers.\e[0m'
+        echo
+        echo -e '\e[31mTo address the issue efficiently, follow one of these steps:\e[0m'
+        echo -e '\e[31m  1. File an issue in the project'\''s issue tracker with detailed information '\('run '\''composer update --lock --no-install'\'' to fix the issue'\)', and apply any available remote patches as a temporary solution with '\('with fetchpatch'\)'.\e[0m'
+        echo -e '\e[31m  2. If an immediate fix is needed or if reporting upstream isn'\''t suitable, develop a temporary local patch.\e[0m'
+        echo
+
         if [[ "${composerStrictValidation}" == "1" ]]; then
             echo
-            echo -e "\e[31mERROR: composer files validation failed\e[0m"
-            echo
-            echo -e '\e[31mThe validation of the composer.json and composer.lock failed.\e[0m'
-            echo -e '\e[31mMake sure that the file composer.lock is consistent with composer.json.\e[0m'
-            echo
-            echo -e '\e[31mThis often indicates an issue with the upstream project, which can typically be resolved by reporting the issue to the relevant project maintainers.\e[0m'
-            echo
-            echo -e '\e[31mTo address the issue efficiently, follow one of these steps:\e[0m'
-            echo -e '\e[31m  1. File an issue in the project'\''s issue tracker with detailed information '\('run '\''composer update --lock --no-install'\'' to fix the issue'\)', and apply any available remote patches as a temporary solution with '\('with fetchpatch'\)'.\e[0m'
-            echo -e '\e[31m  2. If an immediate fix is needed or if reporting upstream isn'\''t suitable, develop a temporary local patch.\e[0m'
+            echo -e '\e[33mThis check is blocking, set the attribute composerStrictValidation to false to make it not blocking.\e[0m'
             echo
             exit 1
         else
-            echo
-            echo -e "\e[33mWARNING: composer files validation failed\e[0m"
-            echo
-            echo -e '\e[33mThe validation of the composer.json and composer.lock failed.\e[0m'
-            echo -e '\e[33mMake sure that the file composer.lock is consistent with composer.json.\e[0m'
-            echo
-            echo -e '\e[33mThis often indicates an issue with the upstream project, which can typically be resolved by reporting the issue to the relevant project maintainers.\e[0m'
-            echo
-            echo -e '\e[33mTo address the issue efficiently, follow one of these steps:\e[0m'
-            echo -e '\e[33m  1. File an issue in the project'\''s issue tracker with detailed information '\('run '\''composer update --lock --no-install'\'' to fix the issue'\)', and apply any available remote patches as a temporary solution with '\('with fetchpatch'\)'.\e[0m'
-            echo -e '\e[33m  2. If an immediate fix is needed or if reporting upstream isn'\''t suitable, develop a temporary local patch.\e[0m'
             echo
             echo -e '\e[33mThis check is not blocking, but it is recommended to fix the issue.\e[0m'
             echo
