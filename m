From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] dotnet/update.sh: set inherit_errexit
Date: Mon, 14 Apr 2025 21:03:25 +0000
Message-ID: <398678.patch.0cdacffe66a8@nixpkgs.nixlore.dev>
In-Reply-To: <398678@nixpkgs.nixlore.dev>
References: <398678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398678/commits/0cdacffe66a8460bc16c18e79439d408eff90e16
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbdad8704f12f459636f11a65aef880a9cb82563)
---
 pkgs/development/compilers/dotnet/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index be3e5c6f9086..c28c7752b8ef 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -3,6 +3,7 @@
 # shellcheck shell=bash
 
 set -Eeuo pipefail
+shopt -s inherit_errexit
 
 rids=({linux-{,musl-}{arm,arm64,x64},osx-{arm64,x64},win-{arm64,x64,x86}})
 
@@ -25,7 +26,7 @@ release_platform_attr () {
     local platform="$2"
     local attr="$3"
 
-    jq -er '.[] | select((.rid == "'"$platform"'") and (.name | contains("composite") | not)) | ."'"$attr"'"' <<< "$release_files"
+    jq -r '.[] | select((.rid == "'"$platform"'") and (.name | contains("composite") | not)) | ."'"$attr"'"' <<< "$release_files"
 }
 
 platform_sources () {
