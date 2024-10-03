From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] waydroid: 1.4.2 -> 1.4.3
Date: Thu, 03 Oct 2024 23:00:21 +0000
Message-ID: <346270.patch.a4ee635c8b29@nixpkgs.nixlore.dev>
In-Reply-To: <346270@nixpkgs.nixlore.dev>
References: <346270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346270/commits/a4ee635c8b29a37b2358240df6031696b1ec5cb5
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index 5a7b528ef25b..8ea14e4b7c37 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -21,24 +21,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "waydroid";
-  version = "1.4.2";
+  version = "1.4.3";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "waydroid";
     repo = "waydroid";
     rev = "refs/tags/${version}";
-    hash = "sha256-/dFvhiK3nCOOmAtrYkQEB8Ge8Rf1ea5cDO7puTwS5bI=";
+    hash = "sha256-LejyuGYgW46++95XROuWc13Q+w0l+AzGAl9ekfmAIEk=";
   };
 
-  patches = [
-    # https://github.com/waydroid/waydroid/pull/1218
-    (fetchpatch {
-      url = "https://github.com/waydroid/waydroid/commit/595e0e5b309a79fedaa07d90b9073ddcb156314c.patch";
-      hash = "sha256-A+rUmJbFFhMZ5WpT+QBCTEcn82wJuvmi8Wbcsio41Nk=";
-    })
-  ];
-
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook3
@@ -64,6 +56,7 @@ python3Packages.buildPythonApplication rec {
   installFlags = [
     "PREFIX=$(out)"
     "USE_SYSTEMD=0"
+    "SYSCONFDIR=$(out)/etc"
   ];
 
   preFixup = ''
