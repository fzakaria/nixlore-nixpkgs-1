From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 31 Oct 2025 02:57:22 +0000
Message-ID: <354032.rc2480017304@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2480017304
X-GitHub-Login: CertainLach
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

That doesn't seem right to always host relay on the same host as the control plane, I think it should be split into a different option that is possible to enable without the management/signal
