From: "sanzoghenzo" <sanzoghenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet: 0.9.4 -> 0.10.4
Date: Thu, 19 Dec 2024 20:18:27 +0000
Message-ID: <356163.c2555700411@nixpkgs.nixlore.dev>
In-Reply-To: <356163@nixpkgs.nixlore.dev>
References: <356163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356163#issuecomment-2555700411
X-GitHub-Login: sanzoghenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone wants to upgrade to this version overriding the package, it will need the cache-dir:
> 
> ```
>     systemd.services.silverbullet.serviceConfig = {
>       Environment = "DENO_DIR=/var/cache/silverbullet/deno";
>       CacheDirectory = "silverbullet";
>     };
> ```

Thanks for the info!
I also had to set the path for the KV database to avoid read-only errors (by default, it uses the working directory)

```
SB_KV_DB=/var/lib/silverbullet/silverbullet.db
```
