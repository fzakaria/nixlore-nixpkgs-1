From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expect-failure.sh: fix variabl existence check
Date: Thu, 14 Nov 2024 18:06:51 +0000
Message-ID: <355953.patch.879895bfe4d3@nixpkgs.nixlore.dev>
In-Reply-To: <355953@nixpkgs.nixlore.dev>
References: <355953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355953/commits/879895bfe4d345354cf83b2134fadc6088877c7e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use pkgs.testers.testBuildFailure on the neovim wrapper I got:

> testBuildFailure: Original builder produced exit code: 1
> /nix/store/ms79njxnpys354nc5n9v27qh4i5g1gjj-expect-failure.sh: line 37: __structuredAttrs: unbound variable

-v seems a safer choice ?
---
 pkgs/build-support/testers/expect-failure.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/expect-failure.sh b/pkgs/build-support/testers/expect-failure.sh
index 9c725d48bf34..8586a2143187 100644
--- a/pkgs/build-support/testers/expect-failure.sh
+++ b/pkgs/build-support/testers/expect-failure.sh
@@ -37,7 +37,7 @@ echo "testBuildFailure: Original builder produced exit code: $r"
 #
 # # from stdenv setup.sh
 getAllOutputNames() {
-    if [ -n "$__structuredAttrs" ]; then
+    if [ -v "__structuredAttrs" ]; then
         echo "${!outputs[*]}"
     else
         echo "$outputs"
