From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 07 Feb 2024 12:39:29 +0000
Message-ID: <274052.rc1481412140@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1867712496@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1867712496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1481412140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,205 @@
> [...]
> +      '';
> +      description = lib.mdDoc ''
> +        Draupnir settings (see [Draupnir's default configuration](https://github.com/the-draupnir-project/Draupnir/blob/main/config/default.yaml) for available settings).
> +        These settings will override settings made by the module config.
> +      '';
> +      default = { };
> +      type =  types.submodule {
> +        options = {

```suggestion
      type =  types.submodule {
        freeformType = format.type;
        options = {
```

Limit the possible values to what can be expressed in your format.
