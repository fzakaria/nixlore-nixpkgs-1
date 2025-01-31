From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 31 Jan 2025 19:34:43 +0000
Message-ID: <336988.c2628192341@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2628192341
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand but this was utterly frustrating to stumble across because I don't believe my use-case is rare at all (cloud VMs or anything that uses network boot) and I would have had expected more thorough testing of the basic features of a DHCP client after such a breaking change.

Anyway, I managed to fix this with the following:
```
  systemd.services.dhcpcd = {
    serviceConfig = {
      ProtectHostname = lib.mkForce false;
      SystemCallFilter = lib.mkBefore [ "sethostname" ];
      AmbientCapabilities = [ "CAP_SYS_ADMIN" ];
    };
  };
```
Let me know if this makes sense to you and I can make a PR.

This took even more time to debug because yet another breaking change happened in #359571 which has a side effect of changing the default hostname from `localhost` to `nixos`, and dhcpcd only changes the hostname if it is `localhost` or `localhost.localdomain`. So now adding `env force_hostname=YES` to dhcpcd's config is also needed to fetch the hostname with DHCP. An alternative would be to specify the new default hostname of NixOS in dhcpcd's derivation using the `--with-default-hostname` configure flag but I'm not sure if it's the best solution.
