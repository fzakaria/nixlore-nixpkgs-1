From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 13:47:59 +0000
Message-ID: <286172.rc1478282806@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1477821188@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1477821188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478282806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -105,6 +105,13 @@ let
>          SYSLOG_IDENTIFIER = logName;
>        };
>      });
> +
> +  toIntBase8 = str:
> +    lib.pipe str [

Left the `toIntBase8` function as is, and wrapped `toDecimalFilePermission` around it.
