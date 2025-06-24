From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pter: init at 3.20.1
Date: Tue, 24 Jun 2025 12:30:54 +0000
Message-ID: <419544.rc2163863634@nixpkgs.nixlore.dev>
In-Reply-To: <419544.patch.2bd18f759fef@nixpkgs.nixlore.dev>
References: <419544@nixpkgs.nixlore.dev> <419544.patch.2bd18f759fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419544#discussion_r2163863634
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

Maybe someone has a better approach on how to fix this on darwin:
```
[CRITICAL] Pter crashed with exception: '_curses.window' object has no attribute 'get_wch'
  File "/nix/store/68cqh2ak0xckfc7jghny3hcb9a8svx7l-pter-3.20.1/lib/python3.13/site-packages/pter/curses.py", line 3469, in run_cursesui
    window.run()
    ~~~~~~~~~~^^
  File "/nix/store/kbii37sh13zhqqs4v46k4bagj8i985qq-python3.13-cursedspace-1.5.2/lib/python3.13/site-packages/cursedspace/application.py", line 59, in run
    raise exception
  File "/nix/store/kbii37sh13zhqqs4v46k4bagj8i985qq-python3.13-cursedspace-1.5.2/lib/python3.13/site-packages/cursedspace/application.py", line 52, in run
    self.main()
    ~~~~~~~~~^^
  File "/nix/store/68cqh2ak0xckfc7jghny3hcb9a8svx7l-pter-3.20.1/lib/python3.13/site-packages/pter/curses.py", line 1950, in main
    key = Key.read(self.screen)
  File "/nix/store/68cqh2ak0xckfc7jghny3hcb9a8svx7l-pter-3.20.1/lib/python3.13/site-packages/pter/key.py", line 60, in read
    value = stdscr.get_wch()
```
