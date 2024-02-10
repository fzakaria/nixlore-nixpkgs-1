From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/node: display an error message when the `name` field is missing
Date: Sat, 10 Feb 2024 23:10:23 +0000
Message-ID: <287894.patch.306a2350fff9@nixpkgs.nixlore.dev>
In-Reply-To: <287894@nixpkgs.nixlore.dev>
References: <287894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287894/commits/306a2350fff95e0ac5e174ca5b0097597f054926
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-npm-package/hooks/npm-install-hook.sh   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index 56e3a883b99a..62d1a05416df 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -5,6 +5,21 @@ npmInstallHook() {
 
     runHook preInstall
 
+    if ! @jq@ -e 'select(.name) | any' package.json; then
+        echo
+        echo
+        echo "ERROR: missing \"name\" field in package.json"
+        echo
+        echo "Here are some ways to fix this:"
+        echo
+        echo "- Add a \"name\" field to your package.json file (with jq: jq '. + {\"name\": \"my-package\"}' package.json | sponge package.json)"
+        echo "- Use a custom \"installPhase\" hook to install the package"
+        echo
+        echo
+
+        exit 1
+    fi
+
     local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
 
     # `npm pack` writes to cache so temporarily override it
