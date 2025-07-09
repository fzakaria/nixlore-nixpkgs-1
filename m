From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: Can't bind built-in SSH server to privileged ports (< 1024, e.g. 22)
Date: Wed, 09 Jul 2025 14:35:08 +0000
Message-ID: <423795.c3052908862@nixpkgs.nixlore.dev>
In-Reply-To: <423795@nixpkgs.nixlore.dev>
References: <423795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423795#issuecomment-3052908862
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is expected, as we opted against supporting binds to privileged ports in `nixos/forgejo`.
> 
> We could revisit this, but for the time you can just use Forgejo's extremely lovely systemd socket support for this. There is a more obvious alternative to this, but it's more likely to break.
> 
> Simply add the following to your `configuration.nix` and you are done:
> 
> { config, ... }:
> 
> {
>   systemd.sockets.forgejo = {
>     requiredBy = [ "forgejo.service" ];
>     wantedBy = [ "sockets.target" ];
> 
>     listenStreams = [
>       (toString config.services.forgejo.settings.server.SSH_PORT)
>     ];
>   };
> }

Oh, interesting, thanks. Is it worth changing a default? Like changing the default port, or doing this socket thing by default? It's not particularly user-friendly that the default SSH configuration (when enabled) throws an error.
