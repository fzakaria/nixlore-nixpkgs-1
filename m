From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 05 Dec 2024 15:25:10 +0000
Message-ID: <354733.rc1871587634@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.f05513f3af28@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.f05513f3af28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1871587634
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -5,6 +5,10 @@
>  let
>  
>    cfg = config.programs.xonsh;
> +  package = cfg.package.overridePythonAttrs (old: {
> +    python3 = pkgs.python3.withPackages (ps: cfg.xontribs);
> +    propagatedBuildInputs = old.propagatedBuildInputs ++ cfg.xontribs;

I'm not sure why `pkgs.xonsh`, the wrapper, has `overridePythonAttrs`. But don't use it here anyway, as it returns an unwrapped xonsh package, which is not able to launch outside a python env.
