From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 07 Feb 2024 12:42:33 +0000
Message-ID: <274052.rc1481415883@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1867712496@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1867712496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1481415883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,205 @@
> [...]
> +        DynamicUser = true;
> +        LoadCredential =
> +          optionals (cfg.accessTokenFile != null) [
> +            "access_token:${cfg.accessTokenFile}"
> +          ] ++
> +          optionals (cfg.pantalaimon.passwordFile != null) [
> +            "pantalaimon_password:${cfg.pantalaimon.passwordFile}"
> +          ];

Isn't that password handled by pantalaimon itself? Why is it passed into draupnirs service context?
