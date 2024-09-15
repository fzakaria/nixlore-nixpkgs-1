From: "ahuston-0" <ahuston-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant secretsFile changes wrt special characters
Date: Sun, 15 Sep 2024 20:20:02 +0000
Message-ID: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140
X-GitHub-Login: ahuston-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I swapped over to the new secretsFile spec for wifi secrets (as per @rnhmjoj). I've put the diff for the config below. `net1` has special characters in the password and connected before I did the swap, `net2` does not have special characters in the password and is still working.
```nix
diff --git a/systems/artemision/wifi.nix b/systems/artemision/wifi.nix
index d431ffa..f02107c 100644
--- a/systems/artemision/wifi.nix
+++ b/systems/artemision/wifi.nix
@@ -6,23 +6,23 @@ in
 {
   networking.wireless = {
     enable = true;
-    environmentFile = config.sops.secrets."wifi-env".path;
+    secretsFile = config.sops.secrets."wifi-env".path;
     userControlled.enable = true;
     networks = {
       "net1" = {
-        psk = "@PASS_net1@";
-        priority = 90;
+        pskRaw = "ext:PASS_net1";
+        priority = 100;
       };
       "net2" = {
-        psk = "@PASS_net2@";
-        priority = 100;
+        pskRaw = "ext:PASS_net2";
+        priority = 90;
       };
...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. swap from `networking.wireless.environmentFile` to `networking.wireless.secretsFile`
2. change the external password references from `psk` to `pskRaw`
3. restart wpa_supplicant
4. `net2` connects but `net1` doesnt

### Expected behavior

I should be able to swap to the new config option and my passwords should still work as expected.

### Notify maintainers

Already tagged earlier in the issue

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux/setup: line 226: sopsImportKeysHook: command not found
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7-zen1, NixOS, 24.11 (Vicuna), 24.11.20240913.345c263`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/nix/store/l3amk5lsakpc93him5kry24kax23sn4h-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342140
