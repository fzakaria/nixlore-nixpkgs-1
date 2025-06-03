From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Tue, 03 Jun 2025 16:57:03 +0000
Message-ID: <413498.c2936308678@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2936308678
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also run a patroni cluster, and examine every module I go to enable to understand how it will behave. I think as a user of a more advanced setup, I expect to have to do more effort.

I don't think forcing a user to read through the entire source of every module they plan on enabling is a fair expectation for any configuration. It should be expected that a module handles itself and no more unless explicitly configured

> > argue it's bad practice for a module to enable and configure another module silently by default
> 
> This is done across the module system for all kinds of reasons. Different authors and maintainers have different goals and expectations. I don't always agree with it, but I do agree that out of box experience is important.

A good out of the box is important, but the trade off here is the default is incorrect and dangerous in any use case where the database is remote, which is an awful out of the box experience 

What would you expect this configuration to do:
```nix
services.forgejo = {
  enable = true;
  database = {
    type = "postgres";
    host = "db.example.com";
    user = "forgejo";
    passwordFile = "...";
  };
}
```

This will currently set up forgojo with connection details for a remote postgres database on "db.example.com". It will _also_ set up a database on the system running forgejo which, best case, is unused, or worst case clobbers an existing database. This is unexpected
