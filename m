From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: maubot (assertion error)
Date: Thu, 07 Dec 2023 10:10:36 +0000
Message-ID: <272627.c1845054301@nixpkgs.nixlore.dev>
In-Reply-To: <272627@nixpkgs.nixlore.dev>
References: <272627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272627#issuecomment-1845054301
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this isn't a build failure (as build failure is for packages failing to build, not module issues), but thanks for the notice. The problem is a missing `builtins.filter` when checking for local Postresql databases with credentials.

It can be fixed by switching

```nix
  postgresDBs = [
    cfg.settings.database
    cfg.settings.crypto_database
    cfg.settings.plugin_databases.postgres
  ];
```

to

```nix
  postgresDBs = builtins.filter isPostgresql [
    cfg.settings.database
    cfg.settings.crypto_database
    cfg.settings.plugin_databases.postgres
  ];
```

in nixos/modules/services/matrix/maubot.nix

I'll only be able to open a PR tomorrow, you can open it now if you want to try contributing, or you can wait for me to open it
