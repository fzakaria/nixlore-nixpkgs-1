From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/authelia: add options for SMTP secrets
Date: Fri, 13 Jun 2025 17:17:52 +0000
Message-ID: <416242.rc2145565081@nixpkgs.nixlore.dev>
In-Reply-To: <416242.patch.836ee826a25f@nixpkgs.nixlore.dev>
References: <416242@nixpkgs.nixlore.dev> <416242.patch.836ee826a25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416242#discussion_r2145565081
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -74,6 +74,30 @@ let
>                  '';
>                };
>  
> +              notifierSmtpPasswordFile = mkOption {
> +                type = types.nullOr types.path;

`types.path` is usually not what you want: this accepts path literals and when somebody uses them wrongly (i.e. `"${toString pathLiteral}"` vs `"${pathLiteral}"`) you end up silently copying things into your store.

`pathWith` is what you'll probably want.
