From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redis: allow to move the state directory
Date: Fri, 21 Jun 2024 08:02:32 +0000
Message-ID: <320607.c2182221268@nixpkgs.nixlore.dev>
In-Reply-To: <320607@nixpkgs.nixlore.dev>
References: <320607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320607#issuecomment-2182221268
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can´t use a bind mount because the `/var/lib/STATE_DIRECTORY` directory is created at run time by systemd `StateDirectory` directive therefore the bind mount will fail as the target and propably source directory (example `/data/redis`) didn´t exist. furthermore with a bind mount mounting you can´t specify permission and ownership.

Did you test it?

The `fileSystems` module creates both source and destination directories, and permissions can be configured with systemd-tmpfiles on the source directory:

```nix
  fileSystems = {
    "/var/lib/foo" = {
      device = "/data/foo";
      options = [ "bind" ];
    };
  };
  systemd.tmpfiles.rules = [
    # Type Path Mode User Group Age Argument
    "d /data/foo 0770 user1 group1 - -"
  ];
```

I didn't test this with systemd, but it [should work](https://github.com/systemd/systemd/issues/25097).
