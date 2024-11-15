From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] folly: add update script
Date: Fri, 15 Nov 2024 16:37:56 +0000
Message-ID: <356219.patch.f86db4874da1@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/f86db4874da1299fe7b09c470ae618c544eaa923
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 3de4d6c632a5..86f626fbce77 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -32,6 +32,8 @@
 
   follyMobile ? false,
 
+  nix-update-script,
+
   # for passthru.tests
   python3,
   watchman,
@@ -178,6 +180,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit boost;
     fmt = fmt_11;
 
+    updateScript = nix-update-script { };
+
     tests = {
       inherit watchman;
       inherit (python3.pkgs) django pywatchman;
