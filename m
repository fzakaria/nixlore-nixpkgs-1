From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canokey-usbip: fix build
Date: Sun, 29 Dec 2024 08:21:28 +0000
Message-ID: <369023.patch.b1148e716525@nixpkgs.nixlore.dev>
In-Reply-To: <369023@nixpkgs.nixlore.dev>
References: <369023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369023/commits/b1148e716525f6d093277852f6c95a88adeadaf2
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canokey-usbip/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/canokey-usbip/package.nix b/pkgs/by-name/ca/canokey-usbip/package.nix
index 99e7b0bd4097..ee1b53bc1222 100644
--- a/pkgs/by-name/ca/canokey-usbip/package.nix
+++ b/pkgs/by-name/ca/canokey-usbip/package.nix
@@ -28,6 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=incompatible-pointer-types"
+    ];
+  };
+
   postInstall = ''
     install -D --target-directory=$out/bin canokey-usbip
   '';
