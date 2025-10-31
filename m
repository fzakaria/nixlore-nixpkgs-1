From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 31 Oct 2025 12:00:41 +0000
Message-ID: <354032.rc2481185784@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2480017304@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2480017304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2481185784
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/proxy.nix b/nixos/modules/services/networking/netbird/proxy.nix
> @@ -0,0 +1,115 @@
> [...]
> +          client_body_timeout 1d;
> +
> +          grpc_pass grpc://${cfg.signalAddress};
> +          grpc_read_timeout 1d;
> +          grpc_send_timeout 1d;
> +          grpc_socket_keepalive on;
> +        '';
> +        locations."/relay".extraConfig = ''

I see your point. However I intend the proxy module to be a easiest possible setup frontend, so people just have to enable a single option for hosting the complete stack. Anything beyond that I don't think we can anticipate what the setups look like.
What if they have the signal on another server? What if the api and dashboard aren't shared?

I would like to keep it as easy as possible and if people have more complicated setups, they can look at the configuration and adapt it to their needs.

But if a split is needed for this to be finally merged I can do it after the 25.11 release, it shouldn't be merged beforehand anyway.
