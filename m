From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 04:03:33 +0000
Message-ID: <332296.rc1808075361@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc1807982960@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc1807982960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1808075361
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +  inherit pname version src;
> +
> +  # warning _FORTIFY_SOURCE requires compiling with optimization (-O)
> +  env.NIX_CFLAGS_COMPILE = "-O";
> +
> +  patches = [
> +    ./dont-install-systemd-units.patch

> Couldn't you modify the location to be inside the derivation?

What for though? The units themselves are part of the nixos module.
