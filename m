From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ucblogo: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:25:49 +0000
Message-ID: <601264.patch.b66ac5a1598b@nixpkgs.nixlore.dev>
In-Reply-To: <601264@nixpkgs.nixlore.dev>
References: <601264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601264/commits/b66ac5a1598b1a44e2f60d765b1e919dc574f053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucblogo/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/ucblogo/package.nix b/pkgs/by-name/uc/ucblogo/package.nix
index 2c2af232cfb6..782027616dbf 100644
--- a/pkgs/by-name/uc/ucblogo/package.nix
+++ b/pkgs/by-name/uc/ucblogo/package.nix
@@ -21,16 +21,24 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QofC7G6IS5TNxwRm23uhuThLou05etGuG/S3Wm29yUI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     autoconf-archive
     texinfo
     texliveTeTeX
     wrapGAppsHook3
+    wxwidgets_3_2 # WX_CONFIG_CHECK
   ];
 
   buildInputs = [
-    wxwidgets_3_2
+    wxwidgets_3_2 # Linked library
+  ];
+
+  configureFlags = [
+    "--with-wx-config=${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}"
   ];
 
   meta = {
