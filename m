From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nautilus-open-any-terminal: init
Date: Thu, 25 Jan 2024 22:12:27 +0000
Message-ID: <283778.rc1467017800@nixpkgs.nixlore.dev>
In-Reply-To: <283778.patch.6d1e022e7cba@nixpkgs.nixlore.dev>
References: <283778@nixpkgs.nixlore.dev> <283778.patch.6d1e022e7cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283778#discussion_r1467017800
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
> @@ -0,0 +1,36 @@
> [...]
> +      gnome.nautilus-python
> +      nautilus-open-any-terminal
> +    ];
> +    programs.dconf = lib.optionalAttrs (cfg.terminal != null) {
> +      enable = true;
> +      profiles.user.databases = [{
> +        settings."com/github/stunkymonkey/nautilus-open-any-terminal".terminal = cfg.terminal;
> +        lockAll = true;

I am unsure about this. locking this makes it system wide unchangeable?
