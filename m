From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocrfeeder: fix build
Date: Tue, 12 Nov 2024 13:40:12 +0000
Message-ID: <355431.patch.dcc7d30300f7@nixpkgs.nixlore.dev>
In-Reply-To: <355431@nixpkgs.nixlore.dev>
References: <355431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355431/commits/dcc7d30300f716e52f27cc1e21ed66ae419cba87
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrfeeder/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/oc/ocrfeeder/package.nix b/pkgs/by-name/oc/ocrfeeder/package.nix
index b2ad88f20e4c..5dc36c45b4ca 100644
--- a/pkgs/by-name/oc/ocrfeeder/package.nix
+++ b/pkgs/by-name/oc/ocrfeeder/package.nix
@@ -35,6 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
   ];
 
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail "import imp" "import importlib.util" \
+      --replace-fail "imp.find_module" "importlib.util.find_spec" \
+      --replace-fail "distutils" "setuptools._distutils"
+  '';
+
   buildInputs = [
     gtk3
     goocanvas2
