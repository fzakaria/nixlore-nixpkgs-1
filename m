From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/fcitx5: fix evaluation
Date: Sat, 31 Aug 2024 13:23:16 +0000
Message-ID: <338621.patch.38cabf32f86b@nixpkgs.nixlore.dev>
In-Reply-To: <338621@nixpkgs.nixlore.dev>
References: <338621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338621/commits/38cabf32f86b756a9c682f2e20fbeca392661dd0
X-GitHub-Login: NickCao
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
