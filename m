From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel/modules-closure: fix incorrect logic in determining presence of kmods
Date: Fri, 13 Nov 2026 08:53:58 +0000
Message-ID: <587564.patch.792865d273bb@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564/commits/792865d273bb7c8c365928412b4aeb8edbb5d34c
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4c2edecc43ff ("aggregateModules: Restrict pathsToLink"), `buildEnv`
creates `$out/lib/modules` unconditionally, therefore it will always
exist but contents depend on the value of `CONFIG_MODULES`.
---
 pkgs/build-support/kernel/modules-closure.sh | 25 ++++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index f49c5ca49929..274c2d3369cf 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -1,7 +1,13 @@
-# When no modules are built, the $out/lib/modules directory will not
-# exist. Because the rest of the script assumes it does exist, we
-# handle this special case first.
-if ! test -d "$kernel/lib/modules"; then
+# No modules are built with `CONFIG_MODULES=n`, and buildEnv always creates
+# $kernel/lib/modules, so detect actual module version directories instead of
+# checking whether the directory exists. A trailing slash would require each
+# entry to resolve to a directory, which fails for broken symlinks during
+# builds, so match plain entries instead.
+shopt -s nullglob
+kernelVersions=("$kernel"/lib/modules/*)
+shopt -u nullglob
+
+if [ ${#kernelVersions[@]} -eq 0 ]; then
     if test -z "$rootModules" || test -n "$allowMissing"; then
         mkdir -p "$out"
         exit 0
@@ -12,7 +18,16 @@ if ! test -d "$kernel/lib/modules"; then
     fi
 fi
 
-version=$(cd $kernel/lib/modules && ls -d *)
+if [ ${#kernelVersions[@]} -gt 1 ]; then
+    echo "Fatal: multiple kernel module versions found in $kernel/lib/modules:" >&2
+    printf '  %s\n' "${kernelVersions[@]}" >&2
+    exit 1
+fi
+
+# Strip the leading path and trailing slash to get the bare version.
+version=${kernelVersions[0]}
+version=${version%/}
+version=${version##*/}
 
 echo "kernel version is $version"
 
