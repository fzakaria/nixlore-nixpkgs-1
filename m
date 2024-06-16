From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Sun, 16 Jun 2024 02:01:07 +0000
Message-ID: <317475.rc1641593903@nixpkgs.nixlore.dev>
In-Reply-To: <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1641593903
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,520 @@
> [...]
> +            "MaxActiveJobs 0"
> +        }
> +        ${
> +          if printerConfig.papplOptions.maxCompletedJobs != null then
> +            "MaxCompletedJobs ${toString printerConfig.papplOptions.maxCompletedJobs}"
> +          else
> +            "MaxCompletedJobs 0"
> +        }

don't have config options in the conditional string if it's the same in both sides of the `if else`

don't have the default be null and the type be nullable when if it's nullable you're setting the value to 0, instead set the default to "0" and remove the null check and the `nullOr`
