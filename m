From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebuild-amount: Fix 'SC2155 (warning): Declare and assign separately to avoid masking return values.'
Date: Thu, 20 Jun 2024 02:42:48 +0000
Message-ID: <321146.patch.893e0f3733ed@nixpkgs.nixlore.dev>
In-Reply-To: <321146@nixpkgs.nixlore.dev>
References: <321146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321146/commits/893e0f3733edbf1d1e7e04970644e60a23ffc551
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/rebuild-amount.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/rebuild-amount.sh b/maintainers/scripts/rebuild-amount.sh
index 32810f6b98c0..0058e8c04ba0 100755
--- a/maintainers/scripts/rebuild-amount.sh
+++ b/maintainers/scripts/rebuild-amount.sh
@@ -81,11 +81,13 @@ newPkgs() {
     # could eat too much memory for a standard 4GiB machine.
     local -a list
     for i in 1 2; do
-        local l="$($MKTEMP)"
+        local l
+        l="$($MKTEMP)"
         list[$i]="$l"
         toRemove+=("$l")
 
-        local expr="$($MKTEMP)"
+        local expr
+        expr="$($MKTEMP)"
         toRemove+=("$expr")
         nixexpr "${!i}" > "$expr"
 
