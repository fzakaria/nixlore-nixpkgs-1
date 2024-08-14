From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: issue warnings when mozilla location service is set
Date: Wed, 14 Aug 2024 01:37:17 +0000
Message-ID: <325430.rc1716196418@nixpkgs.nixlore.dev>
In-Reply-To: <325430.patch.af420ed14944@nixpkgs.nixlore.dev>
References: <325430@nixpkgs.nixlore.dev> <325430.patch.af420ed14944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325430#discussion_r1716196418
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -179,6 +181,12 @@ in
>  
>    ###### implementation
>    config = mkIf cfg.enable {
> +    warnings = optional (cfg.geoProviderUrl == mozillaLocationServices)

```suggestion
    warnings = optional ((cfg.enableWifi || cfg.enable3G) && cfg.geoProviderUrl == mozillaLocationServices)
```

That URL is only used for the `gclue-3g` and `gclue-wifi` sources, so the warning should be gated accordingly.
