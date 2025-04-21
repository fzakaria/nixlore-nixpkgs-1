From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alan_2: unbreak on gcc 14, modernize; alan: modernize
Date: Mon, 21 Apr 2025 21:35:08 +0000
Message-ID: <400242.rc2053024024@nixpkgs.nixlore.dev>
In-Reply-To: <400242.patch.f5d30316a7be@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev> <400242.patch.f5d30316a7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242#discussion_r2053024024
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alan_2/package.nix b/pkgs/by-name/al/alan_2/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "71f23ec79f7f5d66aa5ae9fd3f9b8dae41a89f15";
> +    sha256 = "066jknqz1v6sismvfxjfffl35h14v8qwgcq99ibhp08dy2fwraln";
> +  };
> +
> +  makefile = "Makefile.unix";
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Add a workarounf for -fno-common tollchains like upstream gcc-10.

These typos didn't originate with this PR, but we could use this as an opportunity to fix them:

```suggestion
    # Add a workaround for -fno-common toolchains like upstream gcc-10.
```
