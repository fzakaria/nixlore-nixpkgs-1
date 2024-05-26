From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] wrapCC, wrapBintools: use absolute paths
Date: Sun, 26 May 2024 19:09:37 +0000
Message-ID: <314920.patch.d8f18a9a2fa4@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/d8f18a9a2fa49f78ec04a07c8362771e15d6f89e
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is important to use absolute paths to support compiling for different
platforms with the same target prefix (e.g. otherwise identical but
statically linked platform, or enabling some CPU extensions for host
platform that build platform does not support).

For example, it is common to set
```nix
depsBuildBuild = [ buildPackages.stdenv.cc ];
```
and we don’t want to use CC{,_FOR_BUILD} from PATH lookup in such cases.
See also doc/stdenv/cross-compilation.chapter.md.
---
 pkgs/build-support/bintools-wrapper/setup-hook.sh | 9 ++++++---
 pkgs/build-support/cc-wrapper/setup-hook.sh       | 7 +++++--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index c146cbea80e4..e294c5a80f56 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -54,13 +54,16 @@ fi
 
 export NIX_BINTOOLS${role_post}=@out@
 
+# Note that certain tools (e.g. strip) sometimes don’t have wrappers so we also
+# check the underlying bintools package.
 for cmd in \
     ar as ld nm objcopy objdump readelf ranlib strip strings size windres
 do
     if
-        PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
+        cmd_path=$(PATH=@out@/bin:@bintools_bin@/bin type -P @targetPrefix@${cmd})
     then
-        export "${cmd^^}${role_post}=@targetPrefix@${cmd}";
+        export NIX_${cmd^^}_BASENAME${role_post}=@targetPrefix@${cmd}
+        export ${cmd^^}${role_post}=${cmd_path}
     fi
 done
 
@@ -69,4 +72,4 @@ done
 export NIX_HARDENING_ENABLE
 
 # No local scope in sourced file
-unset -v role_post cmd upper_case
+unset -v role_post cmd cmd_path
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 33a2b62a49b0..d8e68cd8480a 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -107,8 +107,11 @@ fi
 
 export NIX_CC${role_post}=@out@
 
-export CC${role_post}=@named_cc@
-export CXX${role_post}=@named_cxx@
+export NIX_CC_BASENAME${role_post}=@named_cc@
+export NIX_CXX_BASENAME${role_post}=@named_cxx@
+
+export CC${role_post}=@out@/bin/@named_cc@
+export CXX${role_post}=@out@/bin/@named_cxx@
 
 # If unset, assume the default hardening flags.
 : ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}
