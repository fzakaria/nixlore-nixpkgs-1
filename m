From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bagr: init at 0.3.0
Date: Thu, 05 Jun 2025 05:08:24 +0000
Message-ID: <414033.rc2127962106@nixpkgs.nixlore.dev>
In-Reply-To: <414033.patch.d9cfcb047384@nixpkgs.nixlore.dev>
References: <414033@nixpkgs.nixlore.dev> <414033.patch.d9cfcb047384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414033#discussion_r2127962106
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bagr/package.nix b/pkgs/by-name/ba/bagr/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "pwinckles";
> +    repo = "bagr";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tvo9/ywPhYgqj4i+o6lYOmrVnLcyciM7HPdT2dKerO8=";
> +  };
> +
> +  cargoHash = "sha256-r4tgDPyLxTjq/sxNLvlX/2MePUfOwNgranQSSbgDtu0=";
> +

suggestion (non-blocking): Consider adding `versionCheckHook` for easier reviewing future updates.

https://github.com/NixOS/nixpkgs/blob/be60c33b8347c788014f77eb21695b345b888c3e/doc/hooks/versionCheckHook.section.md
```console
> ./bagr --version
bagr 0.3.0

> ./bagr --help
bagr 0.3.0
Peter Winckles <pwinckles@pm.me>
A CLI for interacting with BagIt bags

USAGE:
    bagr [OPTIONS] <SUBCOMMAND>

OPTIONS:
    -h, --help       Print help information
    -q, --quiet      Suppress error messages and other command specific logging
    -V, --verbose    Increase log level
        --version    Print version information

SUBCOMMANDS:
    bag      Create a new bag
    help     Print this message or the help of the given subcommand(s)
    rebag    Update BagIt manifests to match the current state on disk
```
