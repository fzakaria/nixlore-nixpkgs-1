From: "Taliyah Webb" <taliyahmail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fcitx5: fix ignoreUserConfig being ignored in some cases
Date: Mon, 16 Jun 2025 09:29:38 +0000
Message-ID: <417180.patch.93b72119d8c5@nixpkgs.nixlore.dev>
In-Reply-To: <417180@nixpkgs.nixlore.dev>
References: <417180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417180/commits/93b72119d8c5edb8f80aac841f5237945382b8de
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/fcitx5.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index 5488b4fa89c6..9b4284e7ae2e 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -155,9 +155,10 @@ in
       // lib.optionalAttrs (!cfg.waylandFrontend) {
         GTK_IM_MODULE = "fcitx";
         QT_IM_MODULE = "fcitx";
-      }
-      // lib.optionalAttrs cfg.ignoreUserConfig {
-        SKIP_FCITX_USER_PATH = "1";
       };
+
+    environment.sessionVariables = lib.mkIf cfg.ignoreUserConfig {
+      SKIP_FCITX_USER_PATH = "1";
+    };
   };
 }
