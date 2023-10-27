From: "MickaelRoger" <mickael@mickael-roger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] substitue-all-files: Change the separator from \0 to \n.
Date: Fri, 27 Oct 2023 18:48:47 +0000
Message-ID: <263834.patch.0ca3559b02dc@nixpkgs.nixlore.dev>
In-Reply-To: <263834@nixpkgs.nixlore.dev>
References: <263834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263834/commits/0ca3559b02dc83c466a1c0f029b99077fc3bfa41
X-GitHub-Login: Mickael-Roger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using \0 separator with a list of files trigger a bug when file names start with '0'. \0 is interpreted like \00 and instead of passing a list of files ot xargs, a string with a concanetation of all file names concatenated with \00 is piped to xargs.

Using \n as a separator solves this issue

Changes to be committed:
  modified:   pkgs/build-support/substitute-files/substitute-all-files.nix
---
 pkgs/build-support/substitute-files/substitute-all-files.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/substitute-files/substitute-all-files.nix b/pkgs/build-support/substitute-files/substitute-all-files.nix
index 682e976dcfe5..4a8bef4b99c4 100644
--- a/pkgs/build-support/substitute-files/substitute-all-files.nix
+++ b/pkgs/build-support/substitute-files/substitute-all-files.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation ({
     args=
 
     pushd "$src"
-    echo -ne "${lib.concatStringsSep "\\0" args.files}" | xargs -0 -n1 -I {} -- find {} -type f -print0 | while read -d "" line; do
+    echo -ne "${lib.concatStringsSep "\\n" args.files}" | xargs -0 -n1 -I {} -- find {} -type f -print0 | while read -d "" line; do
       mkdir -p "$out/$(dirname "$line")"
       substituteAll "$line" "$out/$line"
     done
