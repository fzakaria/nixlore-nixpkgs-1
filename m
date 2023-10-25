From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:11:07 +0000
Message-ID: <263375.rc1372214981@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.0e2c44748606@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.0e2c44748606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372214981
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/benchexec/package.nix b/pkgs/by-name/be/benchexec/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      # CPU Energy Meter is not added here, because BenchExec should call the
> +      # wrapper configured via `security.wrappers.cpu-energy-meter`
> +      # in `programs.cpu-energy-meter`, which will have the required
> +      # capabilities to access MSR.
> +      # If we add `cpu-energy-meter` here, BenchExec will instead call an executable
> +      # without `CAP_SYS_RAWIO` and fail.
> +      #pkgs.cpu-energy-meter
> +      libseccomp.lib

Is this required both as a propagated build input and as an environment variable? Maybe it's possible to drop one of them?
