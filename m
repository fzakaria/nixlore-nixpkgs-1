From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Mon, 07 Jul 2025 18:40:27 +0000
Message-ID: <418337.rc2190801451@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2188744543@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2188744543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2190801451
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -101,6 +155,5 @@ buildGoModule rec {
>      changelog = "https://github.com/lightninglabs/lightning-terminal/releases/tag/v${version}";
>      maintainers = with lib.maintainers; [ HannahMR ];
>      mainProgram = "litcli";

@starius, IMHO using `litcli` is the least suprising, because AFAIK, the main uses of `meta.mainProgram` is for `nix run` and `testers.testVersion`.

- `nix run` is only for ephemeral uses because its installables are not registered into Nix's garbage collector.
- Running daemons using `nix run` is not the best way to run daemons, instead there should be a `services.$foo.enable` managing all [the setups, hardenings and supervision using systemd](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html).
- Clients usually do not need has much setups and hardenings.
- Installing `pkgs.lightning-terminal` in `environment.systemPackages` or `home.packages` or via `nix-env` would install both `litd` and `litcli` into `$PATH`, so there `meta.mainProgram` is irrelevant.
- `litd` can still be use ephemerally with ` nix shell nixpkgs#lightning-terminal -c litd …`

Of course if you beg to differ, please do.
