From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Thu, 09 May 2024 08:09:50 +0000
Message-ID: <305316.rc1595119897@nixpkgs.nixlore.dev>
In-Reply-To: <305316.patch.5f6207016443@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.patch.5f6207016443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1595119897
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -63,17 +53,14 @@ in
> [...]
> -    environment.shells =
> -      [ "/run/current-system/sw/bin/xonsh"
> -        "${cfg.package}/bin/xonsh"
> -      ];
> -
> +    environment.shells = [
> +      "/run/current-system/sw/bin/xonsh"
> +      "${cfg.package}/bin/xonsh"

why not `(lib.getExe cfg.package)`?

also probably need to set `meta.mainProgram` [here](https://github.com/NixOS/nixpkgs/pull/305316/files#r1595129816)
