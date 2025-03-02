From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: add patch to fix QIF import
Date: Sun, 02 Mar 2025 15:10:05 +0000
Message-ID: <386397.patch.047dde4a9471@nixpkgs.nixlore.dev>
In-Reply-To: <386397@nixpkgs.nixlore.dev>
References: <386397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386397/commits/047dde4a9471c4c6e98817daed5be1afef036230
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index e37c2b170739..0646e82f9032 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -86,6 +86,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/Gnucash/gnucash/commit/579eed1facc0f7834ea70b1a342ebca0f125d788.patch";
       hash = "sha256-XzRPHDPxt2TfeqO48vaNEcfF58neVDMxVqkPKrG5xoM=";
     })
+    # fixes QIF imports: https://bugs.gnucash.org/show_bug.cgi?id=799492
+    (fetchpatch {
+      name = "qif-import.patch";
+      url = "https://github.com/Gnucash/gnucash/commit/6531d3e46b7bee1add61aa6c6aaf8fb1f889a586.patch";
+      hash = "sha256-Lque2w9X9yencNVzI/DfuE3H2dN46yVNnbBdiEQE6/4=";
+    })
   ];
 
   # this needs to be an environment variable and not a cmake flag to suppress
