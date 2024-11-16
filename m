From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch-shebangs: drop use of `sed -i`
Date: Sat, 16 Nov 2024 22:03:06 +0000
Message-ID: <356585.patch.6daf697f8f5f@nixpkgs.nixlore.dev>
In-Reply-To: <356585@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585/commits/6daf697f8f5f8ba93e10b0bce9af6eb87b9e6952
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sed -i` creates a temporary file in the same directory as the input
file and replaces the input file with the temporary file. If the input
file is located directly under /nix/store, `sed -i` will attempt to
create a temporary file in /nix/store. This will fail on Darwin with the
sandbox enabled as the default sandbox profile does not allow write
access to /nix/store (see #343576). Fix this by making `sed` write to a
manually-created temporary file instead of using `sed -i`.
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 0553eb04b111..17681df135a8 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -126,7 +126,13 @@ patchShebangs() {
 
                 # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
                 timestamp=$(stat --printf "%y" "$f")
-                sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
+                # Don't use sed -i to avoid creating temp files directly under
+                # /nix/store, which results in sandbox failures on Darwin
+                # (see: https://github.com/NixOS/nixpkgs/issues/343576).
+                tmpPath=$(mktemp)
+                sed -e "1 s|.*|#\!$escapedInterpreterLine|" "$f" > "$tmpPath"
+                chmod --reference="$f" "$tmpPath"
+                mv "$tmpPath" "$f"
                 touch --date "$timestamp" "$f"
             fi
         fi
