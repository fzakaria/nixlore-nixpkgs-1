From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fcitx5: fix evalute
Date: Sat, 31 Aug 2024 13:17:12 +0000
Message-ID: <338617.patch.872d58282974@nixpkgs.nixlore.dev>
In-Reply-To: <338617@nixpkgs.nixlore.dev>
References: <338617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338617/commits/872d582829740f6946eefdcf7e2158e0b010362c
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/fcitx5.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
index a29e26423e06..cba0da6d815f 100644
--- a/nixos/modules/i18n/input-method/fcitx5.nix
+++ b/nixos/modules/i18n/input-method/fcitx5.nix
@@ -119,15 +119,15 @@ in
     ];
     environment.etc =
       let
-        lib.optionalFile = p: f: v: lib.optionalAttrs (v != { }) {
+        optionalFile = p: f: v: lib.optionalAttrs (v != { }) {
           "xdg/fcitx5/${p}".text = f v;
         };
       in
       lib.attrsets.mergeAttrsList [
-        (lib.optionalFile "config" (lib.generators.toINI { }) cfg.settings.globalOptions)
-        (lib.optionalFile "profile" (lib.generators.toINI { }) cfg.settings.inputMethod)
+        (optionalFile "config" (lib.generators.toINI { }) cfg.settings.globalOptions)
+        (optionalFile "profile" (lib.generators.toINI { }) cfg.settings.inputMethod)
         (lib.concatMapAttrs
-          (name: value: lib.optionalFile
+          (name: value: optionalFile
             "conf/${name}.conf"
             (lib.generators.toINIWithGlobalSection { })
             value)
