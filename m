From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 12:41:45 +0000
Message-ID: <336994.c2308381427@nixpkgs.nixlore.dev>
In-Reply-To: <336994@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#issuecomment-2308381427
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built the following things so far, with success:
* PHP 8.4
* `python3.pkgs.psycopg2`
* `postgresqlPackages.tsja`
* `postgresqlPackages.pgvecto-rs`
* `postgresqlPackages.tsja`
* libdbiDrivers
* bacula


Can take a look into

```
ERROR:  Error installing /nix/store/8ms1n7ms7acp8xqcsg7bdqv8bsjbjd8k-pg-1.2.3.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/zv1lgkq0aza3zap1xzry95cd53973nam-ruby3.3-pg-1.2.3/lib/ruby/gems/3.3.0/gems/pg-1.2.3/ext
/nix/store/r0ypxm1x0jf2v1837j7kcz56kjsc7rkp-ruby-3.3.4/bin/ruby extconf.rb --with-pg-config\=/nix/store/674zd30h0laaraw77a1c4pw0av55hd08-postgresql-16.4-dev/bin/pg_config
Using config values from /nix/store/674zd30h0laaraw77a1c4pw0av55hd08-postgresql-16.4-dev/bin/pg_config
```

from `/nix/store/v325dyz38dcqrpk58h20sq43xabyykpr-ruby3.3-pg-1.2.3.drv` (while building `zammod`) now.
