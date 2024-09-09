From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-identity-broker: use hash from upstream Packages file
Date: Mon, 09 Sep 2024 16:19:55 +0000
Message-ID: <340811.patch.c1c9a14be711@nixpkgs.nixlore.dev>
In-Reply-To: <340811@nixpkgs.nixlore.dev>
References: <340811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340811/commits/c1c9a14be7113c4e9422732fcd344eeed969b72d
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-identity-broker/update.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-identity-broker/update.sh b/pkgs/by-name/mi/microsoft-identity-broker/update.sh
index f91583a761df..ecd363cfc409 100755
--- a/pkgs/by-name/mi/microsoft-identity-broker/update.sh
+++ b/pkgs/by-name/mi/microsoft-identity-broker/update.sh
@@ -12,15 +12,19 @@ echo "$index_file" | while read -r line; do
     if [[ "$line" =~ ^Version:[[:space:]]*(.*) ]]; then
         Version="${BASH_REMATCH[1]}"
     fi
+    if [[ "$line" =~ ^SHA256:[[:space:]]*(.*) ]]; then
+        SHA256="${BASH_REMATCH[1]}"
+    fi
 
     if ! [[ "$line" ]] && [[ "${Package}" == "microsoft-identity-broker" ]]; then
         if ( dpkg --compare-versions ${Version} gt ${latest_version} ); then
             latest_version="${Version}"
+            sri_hash=$(nix-hash --to-sri --type sha256 "$SHA256")
 
-            echo $latest_version
+            echo $latest_version $sri_hash
         fi
 
         Package=""
         Version=""
     fi
-done | tail -n 1 | (read version; update-source-version microsoft-identity-broker $version)
+done | tail -n 1 | (read version hash; update-source-version microsoft-identity-broker $version $hash)
