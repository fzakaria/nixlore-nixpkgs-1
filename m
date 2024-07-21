From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 21:11:36 +0000
Message-ID: <274052.rc1685812822@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2190360539@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2190360539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685812822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,260 @@
> [...]
> +        assertion = cfg.pantalaimon.enable -> cfg.accessTokenFile == null;
> +        message = "Unset services.draupnir.accessTokenFile, as it has no effect when Pantalaimon is enabled.";
> +      }
> +
> +      # pantalaimon disabled - use accessTokenFile instead of passwordFile
> +      {
> +        assertion = !cfg.pantalaimon.enable -> cfg.accessTokenFile != null;
> +        message = "Set services.draupnir.accessTokenFile, as it is required in order to use Draupnir witout Pantalaimon.";

```suggestion
        message = "Set services.draupnir.accessTokenFile, as it is required in order to use Draupnir without Pantalaimon.";
```
