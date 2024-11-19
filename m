From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Tue, 19 Nov 2024 11:58:05 +0000
Message-ID: <357105.rc1848215526@nixpkgs.nixlore.dev>
In-Reply-To: <357105.patch.bfc160a84c63@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev> <357105.patch.bfc160a84c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#discussion_r1848215526
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/signal.nix b/nixos/modules/services/networking/netbird/signal.nix
> @@ -41,6 +46,17 @@ in
>        description = "Internal port of the signal server.";
>      };
>  
> +    extraOptions = mkOption {
> +      type = listOf str;
> +      default = [ "--metrics-port 9091" ];

Not sure this works as the `escapeSystemdExecArgs` below will put this whole string in quotes so this will parse as one argument not the two it's supposed to be. I think we should concat these using `concatStringsSep` and append outside of the `escapeSystemdArgs` call.

Should probably do the same for the management service as well.
