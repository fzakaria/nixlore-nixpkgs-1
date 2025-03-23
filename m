From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nixos container with private networking no longer start
Date: Sun, 23 Mar 2025 17:59:54 +0000
Message-ID: <389104.c2746340960@nixpkgs.nixlore.dev>
In-Reply-To: <389104@nixpkgs.nixlore.dev>
References: <389104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389104#issuecomment-2746340960
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I use
```
{ config, lib, ... }:
{
  systemd.network.networks = lib.mapAttrs' (n: v:
    lib.nameValuePair ("20-" + n)
      {
      matchConfig = { Name = "ve-" + n; };
      routes = [
        {
          Destination = v.localAddress6;
          PreferredSource = v.hostAddress6;
          Metric = 30;
        }
      ];
    }
  ) (lib.filterAttrs (n: v: !isNull v.localAddress6) config.containers);
}
```
as a workaround to make sure that that the container has network connectivity before acme is started, but this approach obviously doesn't work for imperative containers.
