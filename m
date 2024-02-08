From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Thu, 08 Feb 2024 14:53:00 +0000
Message-ID: <284814.rc1483104353@nixpkgs.nixlore.dev>
In-Reply-To: <284814.patch.6d8391a3ce15@nixpkgs.nixlore.dev>
References: <284814@nixpkgs.nixlore.dev> <284814.patch.6d8391a3ce15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814#discussion_r1483104353
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -1,213 +1,250 @@
> [...]
> -  };
> -
> -  serviceOverrides = mkOption {
> -    type = types.attrs;
> -    description = lib.mdDoc ''
> -      Modify the systemd service. Can be used to, e.g., adjust the sandboxing options.
> -      See {manpage}`systemd.exec(5)` for more options.
> +  config.assertions = flatten (

why is this in the `options.nix` file, which operates on `options`, instead of the `service.nix` file, which operates on `config`?
