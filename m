From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dex module assumes local postgresql
Date: Fri, 20 Oct 2023 03:41:01 +0000
Message-ID: <262151.c1772028863@nixpkgs.nixlore.dev>
In-Reply-To: <262151@nixpkgs.nixlore.dev>
References: <262151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262151#issuecomment-1772028863
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I think that might fix the NAMESPACE error. But not the postgresql errors.

Not sure how to fix the postgresql errors. These are the lines that cause the problems:

```
systemd.services.dex = {
    after = [ "networking.target" ] ++ (optional (cfg.settings.storage.type == "postgres") "postgresql.service");
    BindPaths = optional (cfg.settings.storage.type == "postgres") "/var/run/postgresql";
}
```

Maybe just make `systemd.services.dex.after` and `systemd.services.dex.BindPaths` configurable settings?

And add a `local_postgres` setting that sets the defaults?

Or maybe just add a check for `config.host == "/var/run/postgres"` - but this one seems a little bit yucky.
