From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Sat, 06 Jul 2024 15:55:14 +0000
Message-ID: <318599.c2211804020@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2211804020
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the constraint of keeping the fcgiwrap module options untouched (keeping
the single shared instance), one can partially mitigate the issues on stable as
follows:

1. Have each consumer wrap their `SCRIPT_FILENAME` to drop privileges, to
   avoid their CGI programs running as root.

2. Create a group of users explicitly allowed to use the fcgiwrap socket, and
   bypass the fcgiwrap module to add the matching restriction on the socket.

This approach still relies on the shared fcgiwrap daemon to run as root, and
trusts all users of the group to only run programs dropping their privileges.

Here's an (untested) example for cgit served by nginx:

```nix
{ config, lib, pkgs, ... }:

{
  users = {
    groups.cgit = { };
    users.cgit = {
      isSystemUser = true;
      group = "cgit";
    };
    groups.fcgiwrap.members = [ "nginx" ];
  };

  systemd.sockets.fcgiwrap.socketConfig = {
    SocketGroup = "fcgiwrap";
    SocketMode = "0660";
  };

  security.wrappers."cgit.cgi" = {
    source = "${pkgs.cgit}/cgit/cgit.cgi";
    setuid = true;
    setgid = true;
    owner = "cgit";
    group = "cgit";
  };

  services.nginx.virtualHosts."domain.tld".locations."/".fastcgiParams = {
    SCRIPT_FILENAME = lib.mkForce "${config.security.wrapperDir}/cgit.cgi";
  };
}
```

This mitigation method would need to be applied by the users themselves,
because altering the users and groups in the consumer modules within nixpkgs
would still cause breakage (for example git repositories needing to be
chowned/chmodded). I don't think there's any way we can backport anything
without breaking any existing setup.

I'm not familiar with how advisory are handled. In particular, who should write
and publish them, and where?
