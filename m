From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: issue warnings when mozilla location service is set
Date: Wed, 14 Aug 2024 01:49:27 +0000
Message-ID: <325430.rc1716206489@nixpkgs.nixlore.dev>
In-Reply-To: <325430.patch.af420ed14944@nixpkgs.nixlore.dev>
References: <325430@nixpkgs.nixlore.dev> <325430.patch.af420ed14944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325430#discussion_r1716206489
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -125,7 +127,7 @@ in
>  
>        geoProviderUrl = mkOption {
>          type = types.str;
> -        default = "https://location.services.mozilla.com/v1/geolocate?key=geoclue";
> +        default = mozillaLocationServices;

```suggestion
```

I would suggest changing the defaults given that MLS is defunct and no good alternative exists yet.

So change the default of `enableWifi` and `enable3G` to `false`. Users won't mind because their location service is already broken.

And remove the default URL, but do this conditionally based on `stateVersion` because otherwise it would potentially introduce errors to existing configurations.

```nix
  # ... snip ...
  ##### implementation
  config = mkIf cfg.enable {

    services.geoclue2.geoProviderUrl = lib.mkIf (lib.versionOlder config.system.stateVersion "24.11") (lib.mkOptionDefault mozillaLocationServices);

    # ... snip ...
  }
```
