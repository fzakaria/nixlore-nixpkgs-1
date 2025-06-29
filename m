From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babeltrace2: 2.0.6 -> 2.1.1
Date: Sun, 29 Jun 2025 02:55:33 +0000
Message-ID: <420904.patch.479305951f01@nixpkgs.nixlore.dev>
In-Reply-To: <420904@nixpkgs.nixlore.dev>
References: <420904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420904/commits/479305951f01e8107bc8287608ce1aa70eb1f076
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babeltrace2/package.nix | 23 ++---------------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ba/babeltrace2/package.nix b/pkgs/by-name/ba/babeltrace2/package.nix
index ec9f15e679f8..e26811b6a653 100644
--- a/pkgs/by-name/ba/babeltrace2/package.nix
+++ b/pkgs/by-name/ba/babeltrace2/package.nix
@@ -22,34 +22,15 @@
 
 stdenv.mkDerivation rec {
   pname = "babeltrace2";
-  version = "2.0.6";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "efficios";
     repo = "babeltrace";
     rev = "v${version}";
-    hash = "sha256-L4YTqPxvWynUBnmAQnlJ2RNbEv9MhBxQOsqbWix8ZwU=";
+    hash = "sha256-ppSPly4HR/oemsX069o6VqwSB1AU1mKRwRepwPORf7I=";
   };
 
-  patches = [
-    # Patches needed for Python 3.12
-    (fetchpatch {
-      # python: Use standalone 'sysconfig' module
-      url = "https://github.com/efficios/babeltrace/commit/452480eb6820df9973d50431a479ca547815ae08.patch";
-      hash = "sha256-YgUKHJzdliNUsTY29E0xxcUjqVWn4EvxyTs0B+O+jrI=";
-    })
-    (fetchpatch {
-      # python: replace distutils with setuptools
-      url = "https://github.com/efficios/babeltrace/commit/6ec97181a525a3cd64cedbcd0df905ed9e84ba03.patch";
-      hash = "sha256-1hlEkPcRUpf2+iEXqHXcCDOaLTg+eaVcahqZlA8m5QY=";
-    })
-    (fetchpatch {
-      # fix: python: monkey patch the proper sysconfig implementation
-      url = "https://github.com/efficios/babeltrace/commit/927263e4ea62877af7240cfdb1514ae949dbfc2e.patch";
-      hash = "sha256-HNRQ7uw26FUKCQ/my6//OL2xsHdOGlQUq5zIKtg9OGw=";
-    })
-  ];
-
   outputs = [
     "out"
     "man"
