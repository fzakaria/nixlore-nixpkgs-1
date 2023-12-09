From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] maintainers/scripts/get-maintainer.sh: Fix (some) `shellcheck` lints
Date: Sat, 09 Dec 2023 13:52:25 +0000
Message-ID: <273140.patch.23fd95b86281@nixpkgs.nixlore.dev>
In-Reply-To: <273140@nixpkgs.nixlore.dev>
References: <273140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273140/commits/23fd95b862819dad635b025b41014b3feb21ac75
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/get-maintainer.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
index fca638b7b892..81fd6e38d901 100755
--- a/maintainers/scripts/get-maintainer.sh
+++ b/maintainers/scripts/get-maintainer.sh
@@ -5,7 +5,7 @@
 set -euo pipefail
 
 declare -A SELECTORS=( [handle]= [email]= [github]= [githubId]= [matrix]= [name]= )
-MAINTAINERS_DIR="$(dirname $0)/.."
+MAINTAINERS_DIR="$(dirname "$0")/.."
 
 die() {
   tput setaf 1 # red
@@ -31,7 +31,7 @@ parseArgs() {
     shift
   fi
   [ -z "${SELECTORS[$selector]-n}" ] || {
-    echo "Valid selectors are: ${!SELECTORS[@]}" >&2
+    echo "Valid selectors are:" "${!SELECTORS[@]}" >&2
     die "invalid selector '$selector'"
   }
 
