From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:14:09 +0000
Message-ID: <381975.rc1955719666@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.656aeb87bf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955719666
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [
> +    pypaInstallHook
> +    setuptoolsBuildHook
> +  ];
> +
> +  buildInputs = [
> +    # zstd from top-level scope, not python-modules scope
> +    pkgs.zstd

Would python3Packages.zstd actually be used here if we just took `zstd` as an argument directly instead of `pkgs`? Using `pkgs` should be avoided
