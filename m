From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: fix reproducibility of buildComposerProject2
Date: Sun, 22 Sep 2024 17:00:49 +0000
Message-ID: <343762.patch.a9d1d29522a9@nixpkgs.nixlore.dev>
In-Reply-To: <343762@nixpkgs.nixlore.dev>
References: <343762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343762/commits/a9d1d29522a94ef85ea47e2e474b54db4dbd86ec
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/builders/v2/hooks/composer-vendor-hook.sh           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
index 7a14e544ae0d..f6d1157456f7 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
@@ -60,8 +60,10 @@ composerVendorBuildHook() {
     echo "Executing composerVendorBuildHook"
 
     composer \
-        --apcu-autoloader \
-        --apcu-autoloader-prefix="$(jq -r -c 'try ."content-hash"' < composer.lock)" \
+        # The acpu-autoloader is not reproducible and has to be disabled.
+        # Upstream PR: https://github.com/composer/composer/pull/12090
+        # --apcu-autoloader \
+        # --apcu-autoloader-prefix="$(jq -r -c 'try ."content-hash"' < composer.lock)" \
         --no-interaction \
         --no-progress \
         --optimize-autoloader \
