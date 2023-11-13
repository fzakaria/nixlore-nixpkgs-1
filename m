From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix-darwin-dylib-names: correct failure filter
Date: Mon, 13 Nov 2023 13:37:48 +0000
Message-ID: <267213.patch.0c6e4ced0ac3@nixpkgs.nixlore.dev>
In-Reply-To: <267213@nixpkgs.nixlore.dev>
References: <267213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267213/commits/0c6e4ced0ac307aa95e7ede1dc4f30bd7f46a5dc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out` is an output path in the store. The condition should be checking
the output of `install_name_tool`, which is `$int_out`.
---
 pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
index e103fe77d9be..496a9a980d53 100644
--- a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
+++ b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
@@ -26,7 +26,7 @@ fixDarwinDylibNames() {
         int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
         result=$?
         if [ "$result" -ne 0 ] &&
-            ! grep "shared library stub file and can't be changed" <<< "$out"
+            ! grep "shared library stub file and can't be changed" <<< "$int_out"
         then
             echo "$int_out" >&2
             exit "$result"
