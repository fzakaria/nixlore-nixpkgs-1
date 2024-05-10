From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: do not use unqualified 'cat' in execStart script
Date: Fri, 10 May 2024 23:32:16 +0000
Message-ID: <280720.c2105381235@nixpkgs.nixlore.dev>
In-Reply-To: <280720@nixpkgs.nixlore.dev>
References: <280720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280720#issuecomment-2105381235
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ultimately I'm passing an EnvironmentFile directly (overriding ExecStart to avoid using the wrapper)
```
{ config, lib, pkgs, ... }:

{
  services.anki-sync-server = {
   enable = true;
   users = [
     # need a user to not trigger assertion
     { username = "dummy";
       password = "unused";
     }
   ];
  };

  systemd.services.anki-sync-server = {
    serviceConfig = {
      EnvironmentFile = /etc/nixos/secrets/anki_users;
      User = "ankisyncd";
      ExecStart = lib.mkForce (lib.getExe pkgs.anki-sync-server);
    };
    confinement = {
      enable = true;
      binSh = null;
      mode = "chroot-only";
    };
  };
}
```

systemd reads the secrets file directly so it doesn't touch the store, but it requires formatting this properly (SYNC_USERx=user:pass) so it's not really user friendly (I guess?)
