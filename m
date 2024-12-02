From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gopass: add passthru.tests.version
Date: Mon, 02 Dec 2024 02:49:32 +0000
Message-ID: <360950.patch.1da2983cbd4b@nixpkgs.nixlore.dev>
In-Reply-To: <360950@nixpkgs.nixlore.dev>
References: <360950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360950/commits/1da2983cbd4baa81f5c7f7e89bd20a9a09b38691
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 56281de02ee4..e88eb4eb7398 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -10,7 +10,9 @@
   xclip,
   wl-clipboard,
   passAlias ? false,
+  testers,
   nix-update-script,
+  gopass,
 }:
 
 buildGoModule rec {
@@ -69,6 +71,10 @@ buildGoModule rec {
   passthru = {
     inherit wrapperPath;
 
+    tests.version = testers.testVersion {
+      package = gopass;
+    };
+
     updateScript = nix-update-script { };
   };
 
