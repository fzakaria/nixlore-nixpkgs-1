From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sysctl: Harden default options
Date: Wed, 22 May 2024 18:16:45 +0000
Message-ID: <312056.rc1610444454@nixpkgs.nixlore.dev>
In-Reply-To: <312056.patch.0b5e99486f9f@nixpkgs.nixlore.dev>
References: <312056@nixpkgs.nixlore.dev> <312056.patch.0b5e99486f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312056#discussion_r1610444454
X-GitHub-Login: acid-bong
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

`kernel.sysrq` can take more values than just 0 and 1, there's also powers of 2, all the way up to 256, that enable only one-two operations at a time and thus are less powerful than 1 ([source](https://docs.kernel.org/admin-guide/sysrq.html)). Maybe change the type to unsigned integer?
