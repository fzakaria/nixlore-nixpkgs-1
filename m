From: "Raroh73" <96078496+Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions: use sri hashes in update script
Date: Wed, 12 Feb 2025 21:55:59 +0000
Message-ID: <381560.patch.9cddbd5a5fc2@nixpkgs.nixlore.dev>
In-Reply-To: <381560@nixpkgs.nixlore.dev>
References: <381560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381560/commits/9cddbd5a5fc277a91714b8a87ae78df8d4ed3218
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/update_installed_exts.sh      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index 17fe10604340..dd2e8ef24789 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -43,8 +43,8 @@ function get_vsixpkg() {
     curl --silent --show-error --retry 3 --fail -X GET -o "$EXTTMP/$N.zip" "$URL"
     # Unpack the file we need to stdout then pull out the version
     VER=$(jq -r '.version' <(unzip -qc "$EXTTMP/$N.zip" "extension/package.json"))
-    # Calculate the SHA
-    SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
+    # Calculate the hash
+    HASH=$(nix-hash --flat --sri --type sha256 "$EXTTMP/$N.zip")
 
     # Clean up.
     rm -Rf "$EXTTMP"
@@ -55,7 +55,7 @@ function get_vsixpkg() {
     name = "$2";
     publisher = "$1";
     version = "$VER";
-    sha256 = "$SHA";
+    hash = "$HASH";
   }
 EOF
 }
