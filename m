From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Thu, 04 Jul 2024 21:20:56 +0000
Message-ID: <317618.rc1666068826@nixpkgs.nixlore.dev>
In-Reply-To: <317618.rc1666047943@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.rc1666047943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r1666068826
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  disabledTests = [
> +    # try to download data:
> +    "test_cifti_surfaces_plot"
> +    "test_mriqc_plot_mosaic"
> +    # fails when run under pytest-xdist
> +    "test_reportlets.py"

Played around with flags and options. 
Turns out that if you want to run it on 1 worker, you have to **both** disable the hook using `dontUsePytestXdist = true;`, since it will append `--numprocesses=$NIX_BUILD_CORES` overriding the one in `pytestFlagsArray`.
And add a flag `--numprocesses=1` to `pytestFlagsArray`, to override `-n auto` which is specified in their `pyproject.toml` (I think).

If only one them set, test still run on amount of cores in `/etc/nix/nix.conf`.
When using only 1 core, it took 89 seconds for me, so not too long.
