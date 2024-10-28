From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/stdenv/generic/setup.sh: lint with ShellCheck
Date: Mon, 28 Oct 2024 09:55:23 +0000
Message-ID: <351849.patch.34ebbd650cba@nixpkgs.nixlore.dev>
In-Reply-To: <351849@nixpkgs.nixlore.dev>
References: <351849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351849/commits/34ebbd650cbae6a973dc08bf91b230e0093507ce
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behaviour of [[ -n/-z "${FOO[@]}" ]] is unspecified.
Use [[ -n/-z "${FOO[*]-}" ]] instead
---
 pkgs/stdenv/generic/setup.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 0287b3a90a2a..86e8d764bab1 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -15,6 +15,7 @@ shopt -s inherit_errexit
 # $NIX_DEBUG must be a documented integer level, if set, so we can use it safely as an integer.
 # See the `Verbosity` enum in the Nix source for these levels.
 if ! [[ -z ${NIX_DEBUG-} || $NIX_DEBUG == [0-7] ]]; then
+    # shellcheck disable=SC2016
     printf 'The `NIX_DEBUG` environment variable has an unexpected value: %s\n' "${NIX_DEBUG}"
     echo "It can only be unset or an integer between 0 and 7."
     exit 1
@@ -396,7 +397,7 @@ concatTo() {
     for arg in "$@"; do
         IFS="=" read -r name default <<< "$arg"
         local -n nameref="$name"
-        if [[ ! -n "${nameref[@]}" && -n "$default" ]]; then
+        if [[ -z "${nameref[*]}" && -n "$default" ]]; then
             targetref+=( "$default" )
         elif type=$(declare -p "$name" 2> /dev/null); then
             case "${type#* }" in
