From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:29:16 +0000
Message-ID: <263375.rc1372234570@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1372214981@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1372214981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372234570
X-GitHub-Login: lorenzleutgeb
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

I'll test that.
