From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Tue, 02 Jan 2024 19:15:13 +0000
Message-ID: <277633.rc1439740969@nixpkgs.nixlore.dev>
In-Reply-To: <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1439740969
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -110,6 +112,38 @@ in
> [...]
> +          https://www.freedesktop.org/software/systemd/man/latest/os-release.html#IMAGE_ID=
> +
> +          You would only want to set this option if you're build NixOS appliance images.
> +        '';
> +      };
> +
> +      version = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;

The manpage says:

> A lower-case string (no spaces or other characters outside of 0–9, a–z, ".", "_" and "-")

```suggestion
        type = types.nullOr (types.strMatching "^[a-z0-9._-]+$");
```
