From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/ejabberd: example shows override options
Date: Mon, 02 Dec 2024 19:00:58 +0000
Message-ID: <361174.patch.430712805f04@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174/commits/430712805f04f27cb7b402654002de1de6800d1a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ejabberd.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
index 4e2240a47407..2935d917e9f2 100644
--- a/nixos/modules/services/networking/ejabberd.nix
+++ b/nixos/modules/services/networking/ejabberd.nix
@@ -36,7 +36,20 @@ in
         description = "Whether to enable ejabberd server";
       };
 
-      package = lib.mkPackageOption pkgs "ejabberd" { };
+      package = lib.mkPackageOption pkgs "ejabberd" {
+        example = ''
+          pkgs.ejabberd.override {
+            withImageMagick = true;
+            withLua = true;
+            withMySQL = true;
+            withPostgreSQL = true;
+            withRedis = true;
+            withSIP = true;
+            withSQLite = true;
+            withZlib = false;
+          }
+        '';
+      };
 
       user = lib.mkOption {
         type = lib.types.str;
