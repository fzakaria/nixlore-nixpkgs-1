From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: refactor to use systemd LoadCredential, Switch to systemd.tmpfiles.settings
Date: Mon, 08 Apr 2024 10:20:54 +0000
Message-ID: <301771.rc1555583463@nixpkgs.nixlore.dev>
In-Reply-To: <301771.rc1555539685@nixpkgs.nixlore.dev>
References: <301771@nixpkgs.nixlore.dev> <301771.rc1555539685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301771#discussion_r1555583463
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -134,6 +134,17 @@ in
>        description = lib.mdDoc "Whether all users can write to the consumption dir.";
>      };
>  
> +    createDirs = mkOption {

I guess what @SuperSandro2000 means is to convert `tmpfiles.rules` to `tmpfiles.settings`, like so:

```nix
systemd.tmpfiles.settings."10-paperless" = let
  defaultRule = {
    inherit (cfg) user;
    inherit (config.users.users.${cfg.user}) group;
  };
in {
  "${cfg.dataDir}".d = defaultRule;
  "${cfg.mediaDir}".d = defaultRule;
  "${cfg.consumptionDir}".d = if cfg.consumptionDirIsPublic then { mode = "777"; } else defaultRule;
};
```

Then you can use the module system's builtin features to disable dir creation:
```nix
systemd.tmpfiles.settings."10-paperless" = mkForce {};
```

Yes, this approach is better than an extra option!
