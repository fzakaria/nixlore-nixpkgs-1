From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Thu, 05 Jun 2025 23:26:48 +0000
Message-ID: <407768.c2946894516@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2946894516
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  it's quite trivial on ZFS, yes, but not everyone uses that

Bind mounts are trivial on every filesystem and don't require ZFS. 

> Not everyone is familiar with bind mounts either

The concept is simple enough. 

1. Create a directory at the location you actually want to store the data at
2. Set up a mount configuration for `/var/lib/kanidm` backed by directory created in step 1 and use the `bind` option.

```nix
  fileSystems."/var/lib/kanidm" = {
    device = "/mnt/storage/kanidm";
    options = [ "bind" ];
  };
```

You'll find this kind of set up with various different services in nixpkgs.

Anyway, I'm shutting up now.
