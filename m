From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable multithreading for `xz` decompression
Date: Thu, 26 Oct 2023 05:21:49 +0000
Message-ID: <263446.c1780433755@nixpkgs.nixlore.dev>
In-Reply-To: <263446@nixpkgs.nixlore.dev>
References: <263446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263446#issuecomment-1780433755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also while we're griping about `chromium` build times, I can't believe we still aren't patching shebangs in parallel.
```diff
@@ -299,7 +328,10 @@ let
       # newline.
       find . -type f -perm -0100 -exec sed -i -e '$a\' {} +

-      patchShebangs .
+      # this patches quite a lot of files; running batches of 100
+      # files in parallel improves utilization for multicore builders
+      ${buildPackages.patchShebangsParallel} &> /dev/null   # noisy
+
       # Link to our own Node.js and Java (required during the build):
       mkdir -p third_party/node/linux/node-linux-x64/bin
       ln -s "${pkgsBuildHost.nodejs}/bin/node" third_party/node/linux/node-linux-x64/bin/node
```
```diff
diff --git a/pkgs/build-support/patch-shebangs-parallel/default.nix b/pkgs/build-support/patch-shebangs-parallel/default.nix
new file mode 100644
index 000000000000..9183ac231db8
--- /dev/null
+++ b/pkgs/build-support/patch-shebangs-parallel/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, writeScript
+, bash
+}:
+
+let
+  script =
+    writeScript "patch-shebangs" ''
+        #!${bash}/bin/bash -e
+        isScript() {
+            local fn="$1"
+            local fd
+            local magic
+            exec {fd}< "$fn"
+            read -r -n 2 -u "$fd" magic
+            exec {fd}<&-
+            if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi
+        }
+        source ${../setup-hooks/patch-shebangs.sh}
+        set -o pipefail
+        patchShebangs "$@" | (grep -v '^patching script interpreter paths in ' || true)
+      '';
+in
+''
+  find . -not -type d -print0 | xargs -0 -P$NIX_BUILD_CORES -n100 ${script}
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84f263c9926a..e0a1d3b99198 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1332,6 +1332,8 @@ with pkgs;
     propagatedBuildInputs = [ dieHook ];
   } ../build-support/setup-hooks/shorten-perl-shebang.sh;

+  patchShebangsParallel = callPackage ../build-support/patch-shebangs-parallel { };
+
   singularity-tools = callPackage ../build-support/singularity-tools { };

   stacktile = callPackage ../tools/wayland/stacktile { };
```
