From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wastebin: init at 2.4.3
Date: Wed, 21 Feb 2024 23:13:26 +0000
Message-ID: <287455.rc1498425583@nixpkgs.nixlore.dev>
In-Reply-To: <287455.patch.3bc61ad7ff49@nixpkgs.nixlore.dev>
References: <287455@nixpkgs.nixlore.dev> <287455.patch.3bc61ad7ff49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1498425583
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/wastebin.nix b/nixos/modules/services/misc/wastebin.nix
> @@ -0,0 +1,158 @@
> [...]
> +    mkEnableOption mkPackageOption mkIf mkOption
> +    types mapAttrs isBool getExe boolToString mdDoc optionalAttrs;
> +in
> +{
> +
> +  options.services.wastebin = {
> +
> +    enable = mkEnableOption (mdDoc "Wastenbin pastebin service");

```suggestion
    enable = mkEnableOption "Wastenbin pastebin service";
```
https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1489100382
hasn't been addressed properly.
`lib.mdDoc` can be removed *everywhere*
there is no case where it does anything.

I wont comment on every instance of it as there is many, but every single one can be removed :+1:
