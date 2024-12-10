From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Tue, 10 Dec 2024 22:50:10 +0000
Message-ID: <354733.rc1879025818@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1871587634@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1871587634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1879025818
X-GitHub-Login: Infinidoge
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

Alright fixed it to handle that properly, with the caveat that it now bakes in the assumption that the package will have an `extraPackages` overridable argument. (Added a module argument that composes with xontribs as a compromise.)
