From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 10:38:26 +0000
Message-ID: <311394.rc1627478038@nixpkgs.nixlore.dev>
In-Reply-To: <311394.patch.2b224f0e3c08@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.patch.2b224f0e3c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1627478038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -335,18 +335,27 @@ in rec {
> [...]
> +          }
> +      ).overrideAttrs (_: {
>          # The derivation name is different from the script file name
>          # to keep the script file name short to avoid cluttering logs.
>          name = "unit-script-${scriptName}";
>        });
> -    in "${out}/bin/${scriptName}";
> +    in lib.getExe out;

nice 👍🏼
