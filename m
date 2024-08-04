From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot find cat or pg_dump
Date: Sun, 04 Aug 2024 12:54:00 +0000
Message-ID: <329602.c2267533409@nixpkgs.nixlore.dev>
In-Reply-To: <329602@nixpkgs.nixlore.dev>
References: <329602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329602#issuecomment-2267533409
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we make this default, I think it will add those packages (pkgs.{mysql,postgresql,mariadb}) to nix store even the user doesn't need it. And I prefer to keep the package in minimal.

Personally, I use the following code to use mysqldump

```
systemd.services.borgmatic.path = [ pkgs.mariadb ];
```
