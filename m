From: "IlyaNiklyaev" <ilya.niklyaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: don't use system rm and mktemp
Date: Wed, 08 May 2024 20:09:40 +0000
Message-ID: <310195.patch.879d59508d54@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195/commits/879d59508d54c7fde5c61ab41eefaf5f4b18472d
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When response file is enabled (which is default for clang), cc-wrapper uses
rm and mktemp commands from external $PATH. It breaks clang wrapper on
systems w/o such tools, and using system tools it's not a good idea in general.
So we just take these tools from the nix coretools.
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index b8d170df01b7..3e4e3c468355 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -246,8 +246,8 @@ if [[ -e @out@/nix-support/cc-wrapper-hook ]]; then
 fi
 
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
-    responseFile=$(mktemp "${TMPDIR:-/tmp}/cc-params.XXXXXX")
-    trap 'rm -f -- "$responseFile"' EXIT
+    responseFile=$(@coreutils_bin@/bin/mktemp "${TMPDIR:-/tmp}/cc-params.XXXXXX")
+    trap '@coreutils_bin@/bin/rm -f -- "$responseFile"' EXIT
     printf "%q\n" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
