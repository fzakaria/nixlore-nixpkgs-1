From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] removeReferencesTo: handle empty "${regions[@]}"
Date: Sat, 06 Jan 2024 02:01:20 +0000
Message-ID: <279055.patch.19634b31d6c0@nixpkgs.nixlore.dev>
In-Reply-To: <279055@nixpkgs.nixlore.dev>
References: <279055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279055/commits/19634b31d6c0a5c5262da86f105089fe6f1a255d
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remove-references-to/remove-references-to.sh         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/remove-references-to/remove-references-to.sh b/pkgs/build-support/remove-references-to/remove-references-to.sh
index a4d068eb591e..b0e3b687eb91 100755
--- a/pkgs/build-support/remove-references-to/remove-references-to.sh
+++ b/pkgs/build-support/remove-references-to/remove-references-to.sh
@@ -26,7 +26,16 @@ for i in "$@"; do
     test ! -L "$i" -a -f "$i" && regions+=("$i")
 done
 
+if [[ "${#regions[@]}" -eq 0 ]] ; then
+    if (( "${NIX_DEBUG:-0}" >= 1 )); then
+        echo "removeReferencesTo: no references found" >&2
+    fi
+    exit 0
+fi
+
 for target in "${targets[@]}" ; do
+    # We've already checked that "${regions[@]}" is non-empty.
+    # If it were empty this would fail with the obscure "sed: no input files".
     sed -i -e "s|$target|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" "${regions[@]}"
 done
 
