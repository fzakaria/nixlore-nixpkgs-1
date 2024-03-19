From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electrum: update.nix use temp directory to download files
Date: Tue, 19 Mar 2024 14:50:50 +0000
Message-ID: <297199.patch.69763e60a28b@nixpkgs.nixlore.dev>
In-Reply-To: <297199@nixpkgs.nixlore.dev>
References: <297199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297199/commits/69763e60a28b4e00befe69e0edaf86492e466304
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/update.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/electrum/update.nix b/pkgs/applications/misc/electrum/update.nix
index 509a64378088..123e5ff60160 100644
--- a/pkgs/applications/misc/electrum/update.nix
+++ b/pkgs/applications/misc/electrum/update.nix
@@ -47,6 +47,10 @@ export PATH=${lib.makeBinPath [
   nix
 ]}
 
+tmpdir="$(mktemp -d)"
+trap 'rm -rf -- "$tmpdir"' EXIT
+pushd "$tmpdir"
+
 version=$(curl -L --list-only -- '${downloadPageUrl}' \
     | grep -Po '<a href="\K([[:digit:]]+\.?)+' \
     | sort -Vu \
@@ -69,5 +73,6 @@ gpg --batch --verify "$sigFile" "$srcFile"
 
 sha256=$(nix-prefetch-url --type sha256 "file://$PWD/$srcFile")
 
+popd
 update-source-version electrum "$version" "$sha256"
 ''
