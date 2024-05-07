From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 07 May 2024 18:27:14 +0000
Message-ID: <274052.rc1592900517@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1592900517
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> [...]
> +      }
> +      {
> +        assertion = !(cfg.pantalaimon.enable && cfg.accessTokenFile != null);
> +        message = "Do not specify accessTokenFile when using pantalaimon";
> +      }
> +      {
> +        assertion = !(!cfg.pantalaimon.enable && cfg.accessTokenFile == null);
> +        message = "Specify accessTokenFile when not using pantalaimon";

```suggestion
        assertion = !cfg.pantalaimon.enable -> cfg.accessTokenFile != null;
        message = "Specify services.draupnir.accessTokenFile if Pantalaimon shall not be used.";
```
