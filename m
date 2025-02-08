From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: 1.1.3 -> 1.2.0
Date: Sat, 08 Feb 2025 13:29:56 +0000
Message-ID: <379866.c2645601798@nixpkgs.nixlore.dev>
In-Reply-To: <379866@nixpkgs.nixlore.dev>
References: <379866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379866#issuecomment-2645601798
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not relevant to this PR but looks like the update script is broken due to `nix-prefetch` and using `tag` rather than `rev` which manifests as this error: https://github.com/msteen/nix-prefetch/issues/54 on linux. removing `nix-prefetch` fixes the script.

remove nix-prefetch from update.sh
```diff
diff --git a/pkgs/development/libraries/duckdb/update.sh b/pkgs/development/libraries/duckdb/update.sh
index f3acd176ee86..6e897610aaa6 100755
--- a/pkgs/development/libraries/duckdb/update.sh
+++ b/pkgs/development/libraries/duckdb/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p cacert curl jq moreutils nix-prefetch
+#!nix-shell --pure -i bash -p cacert curl jq moreutils nix
 # shellcheck shell=bash
 
 set -euo pipefail
@@ -32,13 +32,26 @@ get_sha() {
         "https://api.github.com/repos/${owner}/${repo}/git/ref/tags/$1" | jq -r .object.sha
 }
 
+sri_get() {
+    local ouput sri
+    output=$(nix-build  --expr "
+      with import ${nixpkgs} {};
+      duckdb.src.override {
+        tag = \"$1\";
+        hash = lib.fakeHash;
+      }" 2>&1 || true)
+    sri=$(echo "$output" | awk '/^\s+got:\s+/{ print $2 }')
+    [[ -z "$sri" ]] && { echo "$output" >&2; exit 1; }
+    echo "$sri"
+}
+
 tag=$(get_latest)
 version=${tag/v/}
 
 [[ ${version} = $(json_get .version) ]] && { msg "${version} is up to date"; exit 0; }
 
 sha=$(get_sha "${tag}")
-sri=$(nix-prefetch -I nixpkgs="${nixpkgs}" -E "duckdb.overrideAttrs { version = \"${version}\"; }")
+sri=$(sri_get ${tag})
 
 json_set ".version" "${version}"
 json_set ".rev" "${sha}"

```
