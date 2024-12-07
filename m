From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Sat, 07 Dec 2024 21:56:36 +0000
Message-ID: <360215.rc1874569990@nixpkgs.nixlore.dev>
In-Reply-To: <360215.patch.c4902dad75f9@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev> <360215.patch.c4902dad75f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#discussion_r1874569990
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -1,42 +1,168 @@
> [...]
> +    build_flags: dict[str, Args] | None = None,
> +    instantiate_flags: dict[str, Args] | None = None,
> +    copy_flags: dict[str, Args] | None = None,
> +) -> Path:
> +    r = run_wrapper(
> +        [
> +            "nix-instantiate",
> +            "--raw",

Is that a new flag to `nix-instantiate`?

On `nixos-24.11` with nix `2.24.10` I get the following error:
```
$ nixos-rebuild-ng build -f ../default.nix -A bob --target-host bob --build-host bob -vv
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--raw', PosixPath('../default.nix'), '--attr', 'bob.config.system.build.toplevel', '-vv'], kwargs={'stdout': -1}, extra_env=None
error: unrecognised flag '--raw'
Try 'nix-instantiate --help' for more information.
```
