From: "Pavel Sobolev" <contact@paveloom.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbmuxd2: add a missing import of `<algorithm>`
Date: Sun, 29 Dec 2024 08:51:21 +0000
Message-ID: <369039.patch.7ab8b82feb0f@nixpkgs.nixlore.dev>
In-Reply-To: <369039@nixpkgs.nixlore.dev>
References: <369039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369039/commits/7ab8b82feb0f1d861860bda8157d1048690548c9
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbmuxd2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/us/usbmuxd2/package.nix b/pkgs/by-name/us/usbmuxd2/package.nix
index 4d3ac3daa3d5..788b54b58f7e 100644
--- a/pkgs/by-name/us/usbmuxd2/package.nix
+++ b/pkgs/by-name/us/usbmuxd2/package.nix
@@ -53,6 +53,9 @@ clangStdenv.mkDerivation rec {
   postPatch = ''
     # Checking for libgeneral version still fails
     sed -i 's/libgeneral >= $LIBGENERAL_MINVERS_STR/libgeneral/' configure.ac
+
+    # Otherwise, it will complain about no matching function for call to 'find'
+    sed -i 1i'#include <algorithm>' usbmuxd2/Muxer.cpp
   '';
 
   nativeBuildInputs = [
