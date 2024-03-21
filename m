From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electrum: update.nix - use temp directory for downloads
Date: Thu, 21 Mar 2024 11:17:06 +0000
Message-ID: <297692.patch.b9e87f4dd724@nixpkgs.nixlore.dev>
In-Reply-To: <297692@nixpkgs.nixlore.dev>
References: <297692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297692/commits/b9e87f4dd7243a2cedf3ef068aa9c5ecc09be247
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/update.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/electrum/update.nix b/pkgs/applications/misc/electrum/update.nix
index 509a64378088..85004c087d11 100644
--- a/pkgs/applications/misc/electrum/update.nix
+++ b/pkgs/applications/misc/electrum/update.nix
@@ -47,6 +47,11 @@ export PATH=${lib.makeBinPath [
   nix
 ]}
 
+# Download files to a temp directory
+tmpdir=$(mktemp -d --tmpdir electrum-update-XXXX)
+pushd "$tmpdir"
+trap 'rm -r -- "$tmpdir"' EXIT
+
 version=$(curl -L --list-only -- '${downloadPageUrl}' \
     | grep -Po '<a href="\K([[:digit:]]+\.?)+' \
     | sort -Vu \
@@ -69,5 +74,6 @@ gpg --batch --verify "$sigFile" "$srcFile"
 
 sha256=$(nix-prefetch-url --type sha256 "file://$PWD/$srcFile")
 
+popd
 update-source-version electrum "$version" "$sha256"
 ''
