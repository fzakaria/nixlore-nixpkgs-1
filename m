From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 31 Oct 2025 12:20:18 +0000
Message-ID: <354032.rc2481230037@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2480017304@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2480017304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2481230037
X-GitHub-Login: nazarewk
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

I think we could easily make the specific pieces optional in follow-up PRs. Seems like it would be pretty much a bunch of default-on `*.enable` options combined with `mkIf`s
