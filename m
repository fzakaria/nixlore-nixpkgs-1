From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Tue, 19 Nov 2024 21:24:47 +0000
Message-ID: <357105.rc1849074912@nixpkgs.nixlore.dev>
In-Reply-To: <357105.rc1848216477@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev> <357105.rc1848216477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#discussion_r1849074912
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/signal.nix b/nixos/modules/services/networking/netbird/signal.nix
> @@ -41,6 +46,17 @@ in
> [...]
> +    extraOptions = mkOption {
> +      type = listOf str;
> +      default = [ "--metrics-port 9091" ];
> +      description = ''
> +        Additional options given to netbird-signal as commandline arguments.
> +
> +        *Due to the recent addition of a metrics endpoint, this sets the metrics listen port
> +        to `9091` to avoid a port conflict with netbird-signal*

Since the metrics port is now in a dedicated option I opted to remove this note entirely
