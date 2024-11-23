From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud non-default datadir results in empty configuration directory
Date: Sat, 23 Nov 2024 12:22:04 +0000
Message-ID: <356973.c2495461578@nixpkgs.nixlore.dev>
In-Reply-To: <356973@nixpkgs.nixlore.dev>
References: <356973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356973#issuecomment-2495461578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit should be `systemd-tmpfiles-setup`.

I just created a VM like this:

```nix
{
  nextcloud = { pkgs, ... }: {
    services.nextcloud = {
      enable = true;
      home = "/mnt/storage/nextcloud";
      datadir = "/mnt/storage/nextcloud";
      hostName = "nextcloud";
      https = false;
      database.createLocally = true;
      config = {
        adminpassFile = "${pkgs.writeText "adminpass" "foobar"}";
      };
    };
  };
}
```

and created it with `nixos-build-vms`.

As a result, I do get a correctly set up configuration directory within `/mnt/storage/nextcloud`.
Have you checked whether the other non-default testing directory you've used isn't a mountpoint?
