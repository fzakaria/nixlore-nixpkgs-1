From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: heed NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING
Date: Sat, 05 Apr 2025 16:06:52 +0000
Message-ID: <396373.patch.2a23ed26a92c@nixpkgs.nixlore.dev>
In-Reply-To: <396373@nixpkgs.nixlore.dev>
References: <396373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396373/commits/2a23ed26a92cfd9376b91a721aa11cff276dfdfc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in rare cases emitting such a warning can cause build scripts or
test harnesses to get confused, so provide a universal way to
shut this up even if your target doesn't precisely match the
system's
---
 pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
index 6a8c86258284..b56bb39c97a9 100644
--- a/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
+++ b/pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh
@@ -26,7 +26,7 @@ while (("$n" < "$nParams")); do
     esac
 done
 
-if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]]; then
+if $targetPassed && [[ "$targetValue" != "@defaultTarget@" ]] && (( "${NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING:-0}" < 1 )); then
     echo "Warning: supplying the --target $targetValue != @defaultTarget@ argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead." >&2
 elif [[ $0 != *cpp ]]; then
     extraBefore+=(-target @defaultTarget@ @machineFlags@)
