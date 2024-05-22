From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Wed, 22 May 2024 21:48:30 +0000
Message-ID: <312056.rc1610706643@nixpkgs.nixlore.dev>
In-Reply-To: <312056.rc1610444454@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev> <312056.rc1610444454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#discussion_r1610706643
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -34,14 +33,373 @@ in
> [...]
> +            type = types.nullOr highestValueType;
> +            description = "Randomize the address space layout.";
> +            # Randomize the address space layout to make it harder to exploit memory corruption vulnerabilities
> +            default = 2;
> +          };
> +
> +          "kernel.sysrq" = mkOption {
> +            type = types.nullOr types.bool;

Done.
