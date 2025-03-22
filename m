From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Sat, 22 Mar 2025 05:46:17 +0000
Message-ID: <290485.r2707863454@nixpkgs.nixlore.dev>
In-Reply-To: <290485@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#pullrequestreview-2707863454
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Somebody (me) didn't properly test the module before approving it. Whoops.

Anyways, apparently the block needs to be moved like so to after the "cleanedConfig" block, otherwise I believe the password field gets overwritten by the regular password option.
```diff
diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 661c22f62..2af09be2d 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -127,9 +127,4 @@ let
     (lib.concatStringsSep "\n")
   ]) +
-  /* Now we hash the contents of guiPasswordFile and use the result to update the gui password */
-  (lib.optionalString (cfg.guiPasswordFile != null) ''
-     ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" >$RUNTIME_DIRECTORY/password_bcrypt
-     curl -X PATCH --variable "pw_bcrypt@$RUNTIME_DIRECTORY/password_bcrypt" --expand-json '{ "password": "{{pw_bcrypt}}" }' ${curlAddressArgs "/rest/config/gui"}
-  '') +
   /* Now we update the other settings defined in cleanedConfig which are not
   "folders", "devices", or the "guiPasswordFile". */
@@ -141,5 +136,10 @@ let
     ''))
     (lib.concatStringsSep "\n")
-  ]) + ''
+  ]) +
+  /* Now we hash the contents of guiPasswordFile and use the result to update the gui password */
+  (lib.optionalString (cfg.guiPasswordFile != null) ''
+     ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" >$RUNTIME_DIRECTORY/password_bcrypt
+     curl -X PATCH --variable "pw_bcrypt@$RUNTIME_DIRECTORY/password_bcrypt" --expand-json '{ "password": "{{pw_bcrypt}}" }' ${curlAddressArgs "/rest/config/gui"}
+  '') + ''
     # restart Syncthing if required
     if curl ${curlAddressArgs "/rest/config/restart-required"} |

```
