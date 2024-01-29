From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Mon, 29 Jan 2024 19:27:02 +0000
Message-ID: <284736.c1915411568@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1915411568
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `dbus.lib` as a runtime dependency (sometimes adding libs with nix shell does not work properly). Could you try it to see if it makes any difference? I pushed to [my nixpkgs fork](https://github.com/rafaelrc7/nixpkgs/tree/mathematica/dbus-lib-fix).

You can build it locally using:
```sh
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:rafaelrc7/nixpkgs/mathematica/dbus-lib-fix#mathematica
```

And then running
```sh
./result/bin/mathematica
```
