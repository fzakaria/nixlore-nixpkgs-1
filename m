From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 20:23:44 +0000
Message-ID: <397316.rc2040734463@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040734463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,19 @@
> [...]
> 
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/${runtimeDirectoryName}";
> +  # <<< TODO: follow RFC 42, need a libconfuse format first >>>
> +  configFile = pkgs.writeText "postsrsd.conf" ''
> +    secrets-file = "''${CREDENTIALS_DIRECTORY}/secrets-file"
> +    domains = { "${cfg.domain}" }

Can we change this to a list of str so that postfix' with multiple domains are supported? https://github.com/roehling/postsrsd/blob/main/doc/postsrsd.conf#L12
```diff
diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
index 51ed593acc43..5cb0452825c4 100644
--- a/nixos/modules/services/mail/postsrsd.nix
+++ b/nixos/modules/services/mail/postsrsd.nix
@@ -12,7 +12,7 @@
   # <<< TODO: follow RFC 42, need a libconfuse format first >>>
   configFile = pkgs.writeText "postsrsd.conf" ''
     secrets-file = "''${CREDENTIALS_DIRECTORY}/secrets-file"
-    domains = { "${cfg.domain}" }
+    domains = { ${lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.domains)} }
     separator = "${cfg.separator}"
     socketmap = "unix:${runtimeDirectory}/socket"

@@ -42,9 +42,9 @@
         description = "Secret keys used for signing and verification";
       };

-      domain = lib.mkOption {
-        type = lib.types.str;
-        description = "Domain name for rewrite";
+      domains = lib.mkOption {
+        type = with lib.types; listOf str;
+        description = "Local domain names that not need to be rewritten.";
       };

       separator = lib.mkOption {
@@ -77,7 +77,7 @@

   config = lib.mkIf cfg.enable {

-    services.postsrsd.domain = lib.mkDefault config.networking.hostName;
+    services.postsrsd.domains = lib.mkDefault [ config.networking.hostName ];

     users.users = lib.optionalAttrs (cfg.user == "postsrsd") {
       postsrsd = {
```
