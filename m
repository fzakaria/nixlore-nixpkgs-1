From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/pam:_Re=E2=80=90format_according_to_RFC_1?= =?utf-8?q?66?=
Date: Wed, 08 Jan 2025 12:36:26 +0000
Message-ID: <347937.c2577571752@nixpkgs.nixlore.dev>
In-Reply-To: <347937@nixpkgs.nixlore.dev>
References: <347937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347937#issuecomment-2577571752
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a5644837272f..0afcc9b7f0e9 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -142,10 +142,13 @@ let
     in
     {
       imports = [
-        (lib.mkRenamedOptionModule [ "enableKwallet" ] [
-          "kwallet"
-          "enable"
-        ])
+        (lib.mkRenamedOptionModule
+          [ "enableKwallet" ]
+          [
+            "kwallet"
+            "enable"
+          ]
+        )
       ];
 
       options = {
@@ -2517,14 +2520,12 @@ in
         (lib.concatMap lib.attrValues)
         (lib.filter (rule: rule.enable))
         (lib.catAttrs "modulePath")
-        # TODO(@uninsane): replace this warning + lib.filter with just an assertion
         (map (
           modulePath:
-          lib.warnIfNot (lib.hasPrefix "/" modulePath)
-            ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor and will be treated as an error by future versions of nixpkgs; see <https://github.com/NixOS/nixpkgs/pull/314791>''
+          lib.throwIfNot (lib.hasPrefix "/" modulePath)
+            ''non-absolute PAM modulePath "${modulePath}" is unsupported by apparmor''
             modulePath
         ))
-        (lib.filter (lib.hasPrefix "/"))
         lib.unique
         (map (module: "mr ${module},"))
         lib.concatLines
```
