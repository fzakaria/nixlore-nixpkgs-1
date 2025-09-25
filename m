From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql16Packages.postgis: enabling postgis_raster extension fails and crashes postgresql
Date: Thu, 25 Sep 2025 12:09:03 +0000
Message-ID: <409210.c3333639454@nixpkgs.nixlore.dev>
In-Reply-To: <409210@nixpkgs.nixlore.dev>
References: <409210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409210#issuecomment-3333639454
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I cannot any more with this config:

```
  config.services.postgresql = {
    enable = true;
    extensions = (ps: with ps; [ postgis ]);
    ensureDatabases = [ config.mine.common.user ]; 
    ensureUsers = [{ 
      name = config.mine.common.user;
      ensureDBOwnership = true;
      ensureClauses.superuser = true;
    }];
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser    address       auth-method
      local all       all                     peer
      host  all       all  127.0.0.1/32  scram-sha-256
      host  all       all  ::1/128       scram-sha-256
    '';
  };
```
@madsamjp can you still reproduce on your side?
