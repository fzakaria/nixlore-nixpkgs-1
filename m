From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] installShellFiles: add new function installBin
Date: Tue, 06 Aug 2024 00:49:18 +0000
Message-ID: <332612.patch.1c9d4799c297@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612/commits/1c9d4799c297aa0a2c8292d8d4b97992aa7bdd7d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/installShellFiles/setup-hook.sh        | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
index 4f4e215da4df..f51733e5f11f 100644
--- a/pkgs/by-name/in/installShellFiles/setup-hook.sh
+++ b/pkgs/by-name/in/installShellFiles/setup-hook.sh
@@ -233,3 +233,27 @@ installShellCompletion() {
     fi
     return $retval
 }
+
+# installBin <path> [...<path>]
+#
+# Install each argument to $outputBin
+installBin() {
+    local path
+    for path in "$@"; do
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then
+            echo "installBin: installing $path"
+        fi
+        if test -z "$path"; then
+            echo "installBin: error: path cannot be empty" >&2
+            return 1
+        fi
+        local basename
+        # use stripHash in case it's a nix store path
+        basename=$(stripHash "$path")
+
+        local outRoot
+        outRoot=${!outputBin:?}
+
+        install -D --mode=755 --no-target-directory "$path" "${outRoot}/bin/$basename" || return
+    done
+}
