From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools: disable dynamic linker for static pie
Date: Sat, 06 Jan 2024 00:52:07 +0000
Message-ID: <279046.patch.d9176d0d8694@nixpkgs.nixlore.dev>
In-Reply-To: <279046@nixpkgs.nixlore.dev>
References: <279046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279046/commits/d9176d0d8694b76f8c5f4ecaeae8c45ea1adc669
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors what GCC does when given -static-pie, and fixes
supposedly static executables being generated with potentially
nonexistent dynamic linker paths.

Previously:

	% file -L $(nix-build -A pkgsStatic.socat)/bin/socat
	/nix/store/l3rkj19z2ak5935fs93pfxgrwq3qrklc-socat-static-aarch64-unknown-linux-musl-1.8.0.0/bin/socat: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, not stripped

Now:

	% file -L $(nix-build -A pkgsStatic.socat)/bin/socat
	/nix/store/j80qv5qk37p106sc20zr2ydrpcsqs14g-socat-static-aarch64-unknown-linux-musl-1.8.0.0/bin/socat: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), static-pie linked, not stripped
---
 pkgs/build-support/bintools-wrapper/add-hardening.sh | 9 +++++++--
 pkgs/build-support/bintools-wrapper/default.nix      | 1 +
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
index db9553c3fc76..9c290c1f434b 100644
--- a/pkgs/build-support/bintools-wrapper/add-hardening.sh
+++ b/pkgs/build-support/bintools-wrapper/add-hardening.sh
@@ -42,8 +42,13 @@ for flag in "${!hardeningEnableMap[@]}"; do
             || " ${params[*]} " =~ " -r " \
             || " ${params[*]} " =~ " -Ur " \
             || " ${params[*]} " =~ " -i ") ]]; then
-        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie >&2; fi
-        hardeningLDFlags+=('-pie')
+        if (( @isStatic@ )); then
+          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie --no-dynamic-linker >&2; fi
+          hardeningLDFlags+=('-pie' '--no-dynamic-linker')
+        else
+          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling LDFlags -pie >&2; fi
+          hardeningLDFlags+=('-pie')
+        fi
       fi
       ;;
     relro)
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 525b44fe0480..caaaf6ce100d 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -379,6 +379,7 @@ stdenv.mkDerivation {
     gnugrep_bin = lib.optionalString (!nativeTools) gnugrep;
     wrapperName = "BINTOOLS_WRAPPER";
     inherit dynamicLinker targetPrefix suffixSalt coreutils_bin;
+    inherit (targetPlatform) isStatic;
     inherit bintools_bin libc_bin libc_dev libc_lib;
   };
 
