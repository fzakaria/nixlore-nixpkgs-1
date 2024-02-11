From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.envvars: init
Date: Sun, 11 Feb 2024 23:28:18 +0000
Message-ID: <287633.rc1485687933@nixpkgs.nixlore.dev>
In-Reply-To: <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev> <287633.patch.2424bb7de8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633#discussion_r1485687933
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -473,4 +473,56 @@ rec {
>      '') {};
>    };
>  
> +  envvars = {

These entries should have associated documentation in [`nixos/doc/manual/development/settings-options.section.md`](https://github.com/NixOS/nixpkgs/blob/44ea03ae51045e51387cbf6b5d6b35233fec0b56/nixos/doc/manual/development/settings-options.section.md#nix-representable-formats-json-yaml-toml-ini--sec-settings-nix-representable).

This should then be very explicit about what this format is and how it can be used:
- E.g. will it be usable by [systemd's `EnvironmentFile`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#EnvironmentFile=)?
- I assume it will be `source`able in any POSIX shell (any reference to link to?)
- Which environment variables are allowed? Are all casings allowed? Does the case need to be normalised?
