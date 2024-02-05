From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 14:59:28 +0000
Message-ID: <286172.rc1478389609@nixpkgs.nixlore.dev>
In-Reply-To: <286172.rc1477422518@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.rc1477422518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1478389609
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -992,6 +1025,17 @@ in {
> [...]
> +          (
> +            listener:
> +              listener.path != null || (listener.bind_addresses != null && listener.port != null)
> +          ) cfg.settings.listeners;
> +        message = ''
> +          Listener configurations require either `bind_addresses` and `port` for TCP sockets,
> +          or `path` for UNIX domain sockets.
> +        '';

Added an assertion, and mentioned the path. Since `bind_addresses`, `port` and `tls` are unsupported when `path` is set, and any one of them could be null, I decided not to print them.
