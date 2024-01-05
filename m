From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 05 Jan 2024 10:07:49 +0000
Message-ID: <278454.rc1442696882@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1442696882
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,145 @@
> [...]
> +      DEFAULT_EMAIL = lib.mkDefault "changeme@example.com";
> +      DEFAULT_PASSWORD = lib.mkDefault "MyPassword";
> +      ALLOW_SIGNUP = lib.mkDefault "true";
> +
> +      API_DOCS = lib.mkDefault "False";
> +
> +      TOKEN_TIME = lib.mkDefault 24;
> +      TZ = lib.mkDefault "UTC";

This should be:

```suggestion
      TZ = lib.mkDefault config.time.timeZone;
```

But only if `config.time.timeZone` is non-null.

I would suggest taking inspiration from [the paperless module](https://github.com/NixOS/nixpkgs/blob/bd645e8668ec6612439a9ee7e71f7eac4099d4f6/nixos/modules/services/misc/paperless.nix#L16-L29) for this. So do something like:

```nix
systemd.services.mealie.environment = {
  ...
} // (optionalAttrs config.time.timeZone != null) {
  TZ = config.time.timeZone;
} // (builtins.mapAttrs (_: val: builtins.toString val) cfg.extraConfig);
