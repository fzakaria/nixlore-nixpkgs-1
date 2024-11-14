From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 10:50:38 +0000
Message-ID: <355785.rc1842010558@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2435713058@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2435713058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842010558
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,269 @@
> [...]
> +              izzyPort = 8000;
> +              imagemagick = {
> +                convertPath = "convert";
> +                montagePath = "montage";
> +                identifyPath = "identify";
> +              };
> +            };
> +            import = {

As mentioned, this config is quite large and contains many assumptions like directory paths. I guess that the upstream example tries to be exhaustive, i.e. act as documentation for most or all of the config parameters. IMO this should contain only the properties essential for PV to start and have basic functionality successfuly. Things like source paths, metadata matching rules and HW acceleration options should be left to the individual user.
