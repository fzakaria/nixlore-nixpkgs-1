From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 25 May 2025 02:12:45 +0000
Message-ID: <400734.c2907557519@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2907557519
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, reproduced. The specific failing test:
```
       > Failed Tests (1):
       >   bear :: cases/compilation/output/empty_env.sh
```
As I guessed from the name, it's testing the case where the environment is empty:
```
# RUN: cd %T; /nix/store/xk6f9wrxklvj4af6qv00dyn3dk6dpznk-coreutils-9.7/bin/env - %{bear} --verbose --output %t.json -- %{shell} %t/build.sh
```
The test failure is due to gcc failing like this:
```
# | gcc: fatal error: cannot execute 'as': posix_spawnp: Unknown error -1
# | compilation terminated.
```
The issue appears to be that if $PATH is unset, `PATH="$path_backup"` in cc-wrapper.sh does not affect the environment. I am testing this fix and will send a PR if it works:
```
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index a6120931381e..eb5b99643dba 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -249,7 +249,7 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
     printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
 fi
 
-PATH="$path_backup"
+export PATH="$path_backup"
 # Old bash workaround, see above.
 
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
```
