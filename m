From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: fix docs on default package
Date: Sun, 15 Jun 2025 08:28:53 +0000
Message-ID: <416806.rc2147491076@nixpkgs.nixlore.dev>
In-Reply-To: <416806.rc2147341266@nixpkgs.nixlore.dev>
References: <416806@nixpkgs.nixlore.dev> <416806.rc2147341266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416806#discussion_r2147491076
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -120,8 +120,22 @@ in
> [...]
> +            pkgs.postgresql_16
> +          else if versionAtLeast config.system.stateVersion "23.11" then
> +            pkgs.postgresql_15
> +          else if versionAtLeast config.system.stateVersion "22.05" then
> +            pkgs.postgresql_14
> +          else
> +            pkgs.postgresql_13
> +        '';

State version was a NixOS version since I started using NixOS (and people even made effort to "bump" it properly when 21.03 became 21.05), so that would be news to me.

I think nix-darwin is doing that and there were proposals, but I think it would be pretty problematic if people pushed through with it given that I maintain two modules that strongly depend on that schema and there are probably more.

> Aka show postgresql_16 on 24.11, etc.?

Not sure tbh: in my experience people forget about the state version of their systems and end up pretty confused if that happens.

Even I fell for it a few weeks ago at work when I used a module that had a dependency on a state version (without documentation) and staging/production had different state versions configured.
