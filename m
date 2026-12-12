From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dwdiff: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:28:48 +0000
Message-ID: <601265.patch.52114ad2fe85@nixpkgs.nixlore.dev>
In-Reply-To: <601265@nixpkgs.nixlore.dev>
References: <601265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601265/commits/52114ad2fe85cddb0b3f2f30211314f31aad8515
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwdiff/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwdiff/package.nix b/pkgs/by-name/dw/dwdiff/package.nix
index ae7302711853..92041b5991bb 100644
--- a/pkgs/by-name/dw/dwdiff/package.nix
+++ b/pkgs/by-name/dw/dwdiff/package.nix
@@ -16,7 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-3xb+xE3LRn1lpCRqQ2KPk3QZlsF3PpMLkMbd4i3Vjgo=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext # msgfmt
+  ];
 
   buildInputs = [
     gettext
