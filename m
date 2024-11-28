From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] setup.sh: add function removeAllPrefixedFromVar
Date: Thu, 28 Nov 2024 06:40:22 +0000
Message-ID: <359744.patch.fd5eeb97c350@nixpkgs.nixlore.dev>
In-Reply-To: <359744@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744/commits/fd5eeb97c350f0b04b2e05968544ed1eeb7aecff
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 0660c6b642db..397b95f495ed 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -385,6 +385,25 @@ appendToVar() {
     fi
 }
 
+removeAllPrefixedFromVar() {
+    local varName="$1"
+    local -n nameref="$varName"
+    shift
+    if ! [[ -z "${nameref[*]-}" ]] || (("$#" == 0)); then
+        return
+    fi
+    if [[ "$(declare -p "$varName")" =~ "declare -a" ]]; then
+        for prefix in "$@"; do
+            nameref=("${nameref[@]/$prefix}")
+        done
+    else
+        local _arr=()
+        read -ra _arr <<<"$nameref"
+        removeAllPrefixedFromVar _arr "$@"
+        nameref="${_arr[*]}"
+    fi
+}
+
 # Accumulate flags from the named variables $2+ into the indexed array $1.
 #
 # Arrays are simply concatenated, strings are split on whitespace.
