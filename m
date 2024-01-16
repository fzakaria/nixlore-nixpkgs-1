From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 17:07:01 +0000
Message-ID: <276866.rc1453722791@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453722791
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                ${builtins.toString (mapAttrsToList (name: value: "${name}='${value}'") job.tags)} \
> +                :: ${if (job.command == null) then builtins.toString job.paths else job.command}
> +            '';
> +
> +            environment =
> +              {
> +                BUPSTASH_KEY = job.key;
> +                BUPSTASH_SEND_LOG = "/var/lib/bupstash/${name}.${repo}/sendlog";

```suggestion
                BUPSTASH_SEND_LOG = "/var/cache/bupstash/${name}.${repo}/sendlog";
```

This should go into the `CacheDirectory=`, since technically this is a cache that I can throw away, and it will be recreated as needed.
