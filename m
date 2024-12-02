From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/ejabberd: remove imagemagick option
Date: Mon, 02 Dec 2024 19:00:59 +0000
Message-ID: <361174.patch.f374b5d48a21@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174/commits/f374b5d48a21eb33d4d7e51c473b1470809c378c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ejabberd.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
index 2935d917e9f2..cbc7e455a846 100644
--- a/nixos/modules/services/networking/ejabberd.nix
+++ b/nixos/modules/services/networking/ejabberd.nix
@@ -23,6 +23,13 @@ let
 
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "ejabberd"
+      "imagemagick"
+    ] "Instead use `services.ejabberd.package = pkgs.ejabberd.override { withImageMagick = true; };`")
+  ];
 
   ###### interface
 
@@ -100,12 +107,6 @@ in
         description = "Configuration dumps that should be loaded on the first startup";
         example = lib.literalExpression "[ ./myejabberd.dump ]";
       };
-
-      imagemagick = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Add ImageMagick to server's path; allows for image thumbnailing";
-      };
     };
 
   };
@@ -135,7 +136,7 @@ in
       path = [
         pkgs.findutils
         pkgs.coreutils
-      ] ++ lib.optional cfg.imagemagick pkgs.imagemagick;
+      ];
 
       serviceConfig = {
         User = cfg.user;
