From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Mon, 29 Jul 2024 01:27:19 +0000
Message-ID: <328980.rc1694406112@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1694403401@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1694403401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1694406112
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -94,6 +94,43 @@ Executing `nix-shell` will then drop you into an environment equivalent to the
> [...]
>  re-enter the shell.
>  
> +## torch with GPU acceleration {#torch-gpu-accel}
> +
> +The `torch` package included in `nixpkgs` is based on the binary packages by the
> +mlverse team. By default, the CPU version of the package is installed. To enable
> +GPU acceleration, set `config.cudaSupport` to true when importing `nixpkgs` in a
> +`shell.nix`. You will also need to use `nixglhost`. Here is an example of such a

This should be the case, but I don't see any patching happening in this PR so likely it won't work on NixOS either. Should be possible to patch the binaries to operate without tricks on NixOs.
