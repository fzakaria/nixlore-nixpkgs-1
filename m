From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 07:37:06 +0000
Message-ID: <413765.c2948373778@nixpkgs.nixlore.dev>
In-Reply-To: <413765@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#issuecomment-2948373778
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you measure the closure size change with this (`nix-build -A sqlitestudio` with and without, `nix path-info -hS ./result` and `nix path-info -hs ./result`)

```
With plugins:
❯ nix path-info -hS ./result
/nix/store/br8mqk4y2c064bz6hz3dm82pqvh6115g-sqlitestudio-3.4.17	 632.6 MiB
❯ nix path-info -hs ./result
/nix/store/br8mqk4y2c064bz6hz3dm82pqvh6115g-sqlitestudio-3.4.17	  13.8 MiB

Without plugins:
❯ nix path-info -hS ./result
/nix/store/pa2whq570wm5g4xdv6w0hhng9mkdhzmi-sqlitestudio-3.4.17	 506.4 MiB
❯ nix path-info -hs ./result
/nix/store/pa2whq570wm5g4xdv6w0hhng9mkdhzmi-sqlitestudio-3.4.17	  13.8 MiB

Plugin:
❯ nix path-info -hS ./result
/nix/store/aa4nfbvj1ald3g6yfn0n0nmbkq7y8sq2-sqlitestudio-plugins-3.4.17	 392.9 MiB
❯ nix path-info -hs ./result
/nix/store/aa4nfbvj1ald3g6yfn0n0nmbkq7y8sq2-sqlitestudio-plugins-3.4.17	   7.6 MiB
```
