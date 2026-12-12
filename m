From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tomboy-ng: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:05:18 +0000
Message-ID: <601204.patch.2916615b02fd@nixpkgs.nixlore.dev>
In-Reply-To: <601204@nixpkgs.nixlore.dev>
References: <601204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601204/commits/2916615b02fdc7d77cb9c5ad3f772f58927a5a97
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomboy-ng/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
index fd6acef4731e..b33caba49c03 100644
--- a/pkgs/by-name/to/tomboy-ng/package.nix
+++ b/pkgs/by-name/to/tomboy-ng/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fpc,
+  gettext,
   lazarus-qt6,
   autoPatchelfHook,
 
@@ -32,8 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     name = "kcontrols";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     fpc
+    gettext
     lazarus-qt6
     qt6Packages.wrapQtAppsHook
   ]
