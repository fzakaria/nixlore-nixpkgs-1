From: "Tomas Morstein" <1504424+ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: add NSS library path to fix certificate manager
Date: Sat, 18 May 2024 13:38:01 +0000
Message-ID: <312664.patch.69ee2ad2892d@nixpkgs.nixlore.dev>
In-Reply-To: <312664@nixpkgs.nixlore.dev>
References: <312664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312664/commits/69ee2ad2892d2c0e1cb9acbe9392f9024d0e88ed
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master PDF Editor integrates with NSS in order to enable PDF
signing and other related functionality that didn't work
without exporting LD_LIBRARY_PATH=<path-to-nss-libs> manually,
prior running the masterpdfeditor5 binary.

This is no longer needed with this change and everything should
be working out of the box.
---
 pkgs/by-name/ma/masterpdfeditor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ma/masterpdfeditor/package.nix b/pkgs/by-name/ma/masterpdfeditor/package.nix
index 5d75cfb335c4..1b494bb0751d 100644
--- a/pkgs/by-name/ma/masterpdfeditor/package.nix
+++ b/pkgs/by-name/ma/masterpdfeditor/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation rec {
     pkcs11helper
   ];
 
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ nss ]}"
+  ];
+
   dontStrip = true;
 
   installPhase = ''
