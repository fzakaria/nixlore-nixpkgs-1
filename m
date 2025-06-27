From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pter: init at 3.20.1
Date: Fri, 27 Jun 2025 13:30:17 +0000
Message-ID: <419544.rc2172054653@nixpkgs.nixlore.dev>
In-Reply-To: <419544.rc2163863634@nixpkgs.nixlore.dev>
References: <419544@nixpkgs.nixlore.dev> <419544.rc2163863634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419544#discussion_r2172054653
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pter/package.nix b/pkgs/by-name/pt/pter/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  python311Packages,
> +  python3Packages,
> +  qt5,
> +  withQt ? false,
> +}:
> +let
> +  # Use python311Packages on Darwin due to ncurses being disabled in newer versions
> +  pythonPkgs = if stdenv.isDarwin then python311Packages else python3Packages;

> It seems that it is not needed now

Hm, doesn't seem to be the case:
```bash
➜  nixpkgs git:(pter) ✗ ./result/bin/pter todo.txt
➜  nixpkgs git:(pter) ✗ tail -f ~/.cache/pter/pter.log
    raise exception
  File "/nix/store/nvaq9i76f18k5cm5200mqc7x4chz3gj1-python3.13-cursedspace-1.5.2/lib/python3.13/site-packages/cursedspace/application.py", line 52, in run
    self.main()
    ~~~~~~~~~^^
  File "/nix/store/c4bgabx29v66il632504viw1ang5njbn-pter-3.20.1/lib/python3.13/site-packages/pter/curses.py", line 1950, in main
    key = Key.read(self.screen)
  File "/nix/store/c4bgabx29v66il632504viw1ang5njbn-pter-3.20.1/lib/python3.13/site-packages/pter/key.py", line 60, in read
    value = stdscr.get_wch()
```
