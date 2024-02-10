From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 10 Feb 2024 23:25:31 +0000
Message-ID: <274052.rc1485359715@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1485359715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,235 @@
> [...]
> +        options = {
> +          #region Readonly settings - these settings are not configurable
> +          dataPath = mkOption {
> +            type = types.str;
> +            default = "/var/lib/draupnir";
> +            readOnly = true;
> +            description = lib.mdDoc ''
> +              The path where Draupnir stores its data.

```suggestion
              The path where Draupnir stores its data.
              
              ::: {.note}
                If you want to customize where this data is stored, use a bind mount.
              :::
```
