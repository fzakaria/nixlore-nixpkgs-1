From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Tue, 19 Nov 2024 15:43:38 +0000
Message-ID: <357105.rc1848604634@nixpkgs.nixlore.dev>
In-Reply-To: <357105.rc1848215526@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev> <357105.rc1848215526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#discussion_r1848604634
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

I've thought about it and looked at the `escapeSystemdExecArgs` method, and @SuperSandro2000 is probably right we should leave it inside the call and just quote it ourselves, maybe add an example and/or a note so people know they have to do this.
