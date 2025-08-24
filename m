From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: preserve runtime directory
Date: Sun, 24 Aug 2025 14:52:21 +0000
Message-ID: <407068.c3218166366@nixpkgs.nixlore.dev>
In-Reply-To: <407068@nixpkgs.nixlore.dev>
References: <407068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407068#issuecomment-3218166366
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais: I would expect `RuntimeDirectoryPreserve=yes|restart` to work as long as instances are running under the same user (defaulting to `anubis`), am I missing something?
We could also populate `RuntimeDirectory` with the directory names under `/run` from `BIND` and `METRICS_BIND`.

As a mitigation I'm currently forcing `RuntimeDirectory` with a custom value:
```nix
{ config, lib, pkgs, ... }:

{
  services.anubis = {
    instances."<instance 1>" = {
      settings = {
        BIND = "/run/anubis-<instance 1>/anubis.sock";
        ...
      };
    };

    instances."<instance 2>" = {
      settings = {
        BIND = "/run/anubis-<instance 2>/anubis.sock";
        ...
      };
    };
  };

  systemd.services."<instance 1>".serviceConfig = {
    RuntimeDirectory = lib.mkForce "anubis-<instance 1>";
  };
  systemd.services."<instance 2>".serviceConfig = {
    RuntimeDirectory = lib.mkForce "anubis-<instance 2>";
  };
}

```
