From: "liveifsh" <liveifsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo module changes openssh settings even when using built in ssh server
Date: Wed, 07 Jan 2026 22:53:40 +0000
Message-ID: <306205.c3721162045@nixpkgs.nixlore.dev>
In-Reply-To: <306205@nixpkgs.nixlore.dev>
References: <306205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306205#issuecomment-3721162045
X-GitHub-Login: liveifsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it's my fault but it seems like the issue still persists. Minimal reproducible example:

```
{ config, lib, pkgs, ... }:

{
  services.openssh.settings.AcceptEnv = "PLS DON'T CHANGE";
  services.forgejo = {
    enable = true;
    database.type = "postgres";
    lfs.enable = true;
    settings = {
      server = {
        DOMAIN = "192.168.0.106";
        # You need to specify this to remove the port from URLs in the web UI.
        ROOT_URL = "http://${srv.DOMAIN}:3000/";
        HTTP_PORT = 3000;
      };
    };
  };
}
```

The error:
```
error: The option `services.openssh.settings.AcceptEnv' has conflicting definition values:
       - In `/nix/store/05zq22ry219543phf7q87d883kxl6ry7-source/nixos/modules/services/misc/forgejo.nix': "GIT_PROTOCOL"
       - In `/nix/store/hkaf458fllxdwb1yf4010w1shxdp1lfc-source/services/forejo.nix': "PLS DON'T CHANGE"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

Even if I set ```services.forgejo.settings.server.DISABLE_SSH = true;``` the issue persists.

In fact, the only way to get rid of this error is to set ```services.forgejo.settings.server.START_SSH_SERVER = true;```. This will start a separate ssh server on its own port, so the default ssh config will be untouched (according to that part in forgejo.nix (lines 804-806):
```
services.openssh.settings.AcceptEnv = mkIf (
  !cfg.settings.server.START_SSH_SERVER or false
) "GIT_PROTOCOL";
```

I am not sure if it's the right way to do it. It would be a lot more convenient if there was a way to disable that feature without starting the internal ssh server

@pyrox0
