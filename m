From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nixos container with private networking no longer start
Date: Mon, 05 May 2025 05:43:07 +0000
Message-ID: <389104.c2849965927@nixpkgs.nixlore.dev>
In-Reply-To: <389104@nixpkgs.nixlore.dev>
References: <389104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389104#issuecomment-2849965927
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@apfelkuchen6 I have the same issue. However, the workaround you provided did not work for me. 

Below is my modified version of your workaround that I tried (just changed the ip addresses to ipv4).
```
{ config, lib, ... }:
{

  # note for the below magic to work, it assumes you are using systemd's networkd:
  systemd.network.enable = true;
  networking.useNetworkd = true;
 
  # now for the magic
  systemd.network.networks = lib.mapAttrs' (n: v:
    lib.nameValuePair ("20-" + n)
      {
      matchConfig = { Name = "ve-" + n; };
      routes = [
        {
          Destination = v.localAddress;
          PreferredSource = v.hostAddress;
          Metric = 30;
        }
      ];
    }
  ) (lib.filterAttrs (n: v: !isNull v.localAddress) config.containers);
}
```
I was very hopeful it would as this has been plaguing me for days now! But I am still stuck.

Are you sure that this is the workaround which fixed the issue for you? Thanks in advance for your help.
