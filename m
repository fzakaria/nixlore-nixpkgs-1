From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: Can't bind built-in SSH server to privileged ports (< 1024, e.g. 22)
Date: Wed, 09 Jul 2025 14:30:19 +0000
Message-ID: <423795.c3052892757@nixpkgs.nixlore.dev>
In-Reply-To: <423795@nixpkgs.nixlore.dev>
References: <423795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423795#issuecomment-3052892757
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected, as we opted against supporting binds to privileged ports in `nixos/forgejo`.

We could revisit this, but for the time you can just use Forgejo's extremely lovely systemd socket support for this. There is a more obvious alternative to this, but it's more likely to break.

Simply add the following to your `configuration.nix` and you are done:

```nix
{ config, ... }:

{
  systemd.sockets.forgejo = {
    requiredBy = [ "forgejo.service" ];
    wantedBy = [ "sockets.target" ];

    listenStreams = [
      (toString config.services.forgejo.settings.server.SSH_PORT)
    ];
  };
}

```
