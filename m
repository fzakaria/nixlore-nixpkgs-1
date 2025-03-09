From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/pam:_Re=E2=80=90format_according_to_RFC_1?= =?utf-8?q?66?=
Date: Sun, 09 Mar 2025 12:48:34 +0000
Message-ID: <347937.c2708840210@nixpkgs.nixlore.dev>
In-Reply-To: <347937@nixpkgs.nixlore.dev>
References: <347937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347937#issuecomment-2708840210
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolving conflicts with the base branch:
```diff
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 0afcc9b7f0e9..2aa4e43271ae 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1997,7 +1997,7 @@ in
           "required"
           "requisite"
           "sufficient"
-          "lib.optional"
+          "optional"
         ];
         description = ''
           This option sets pam "control".
@@ -2026,7 +2026,10 @@ in
           be changed using {option}`security.pam.u2f.authFile` option.
 
           File format is:
-          `username:first_keyHandle,first_public_key: second_keyHandle,second_public_key`
+          ```
+          <username1>:<KeyHandle1>,<UserKey1>,<CoseType1>,<Options1>:<KeyHandle2>,<UserKey2>,<CoseType2>,<Options2>:...
+          <username2>:<KeyHandle1>,<UserKey1>,<CoseType1>,<Options1>:<KeyHandle2>,<UserKey2>,<CoseType2>,<Options2>:...
+          ```
           This file can be generated using {command}`pamu2fcfg` command.
 
           More information can be found [here](https://developers.yubico.com/pam-u2f/).
@@ -2309,7 +2312,7 @@ in
           the YubiCloud.
 
           Use "challenge-response" for offline validation using YubiKeys with HMAC-SHA-1
-          Challenge-Response configurations. See the man-page ykpamcfg(1) for further
+          Challenge-Response configurations. See the man-page {manpage}`ykpamcfg(1)` for further
           details on how to configure offline Challenge-Response validation.
 
           More information can be found [here](https://developers.yubico.com/yubico-pam/Authentication_Using_Challenge-Response.html).
```
