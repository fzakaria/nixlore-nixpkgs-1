From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] testers.testEqualArrayOrMap: unwrap namerefs before passing to avoid nesting
Date: Wed, 19 Feb 2025 00:46:18 +0000
Message-ID: <383214.patch.40019a5e1477@nixpkgs.nixlore.dev>
In-Reply-To: <383214@nixpkgs.nixlore.dev>
References: <383214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383214/commits/40019a5e1477950340f37148ac7e8a3308245d18
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../testers/testEqualArrayOrMap/assert-equal-array.sh         | 4 ++--
 .../testers/testEqualArrayOrMap/assert-equal-map.sh           | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
index 92fa981e44ee..ef43dedba625 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-array.sh
@@ -18,12 +18,12 @@ assertEqualArray() {
   local -nr expectedArrayRef="$1"
   local -nr actualArrayRef="$2"
 
-  if ! isDeclaredArray expectedArrayRef; then
+  if ! isDeclaredArray "${!expectedArrayRef}"; then
     nixErrorLog "first arugment expectedArrayRef must be an array reference to a declared array"
     exit 1
   fi
 
-  if ! isDeclaredArray actualArrayRef; then
+  if ! isDeclaredArray "${!actualArrayRef}"; then
     nixErrorLog "second arugment actualArrayRef must be an array reference to a declared array"
     exit 1
   fi
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh
index f66fab4f8468..b601f9e424e9 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/assert-equal-map.sh
@@ -18,12 +18,12 @@ assertEqualMap() {
   local -nr expectedMapRef="$1"
   local -nr actualMapRef="$2"
 
-  if ! isDeclaredMap expectedMapRef; then
+  if ! isDeclaredMap "${!expectedMapRef}"; then
     nixErrorLog "first arugment expectedMapRef must be an associative array reference to a declared associative array"
     exit 1
   fi
 
-  if ! isDeclaredMap actualMapRef; then
+  if ! isDeclaredMap "${!actualMapRef}"; then
     nixErrorLog "second arugment actualMapRef must be an associative array reference to a declared associative array"
     exit 1
   fi
