From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tacacsplus: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:56:12 +0000
Message-ID: <601289.patch.eb0024a9f387@nixpkgs.nixlore.dev>
In-Reply-To: <601289@nixpkgs.nixlore.dev>
References: <601289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601289/commits/eb0024a9f3871da1d07f1fee89de03a28a37b012
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tacacsplus/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tacacsplus/package.nix b/pkgs/by-name/ta/tacacsplus/package.nix
index 4222801cbe72..c4ad0ae72568 100644
--- a/pkgs/by-name/ta/tacacsplus/package.nix
+++ b/pkgs/by-name/ta/tacacsplus/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7j5AOgecdcrRPOnkUcGvARWwZHFCdlu9heYNep8/P9I=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     flex
     bison
@@ -31,7 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     tcp_wrappers
   ];
 
-  configureFlags = lib.optionals (!withLibWrap) [
+  configureFlags = [
+    # Interpreter of tac_convert
+    "ac_cv_path_PERLV_PATH=${lib.getExe perl}"
+  ]
+  ++ lib.optionals (!withLibWrap) [
     "--with-libwrap=no"
   ];
 
