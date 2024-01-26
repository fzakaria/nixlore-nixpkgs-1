From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nautilus-open-any-terminal: init
Date: Fri, 26 Jan 2024 07:31:46 +0000
Message-ID: <283778.rc1467305072@nixpkgs.nixlore.dev>
In-Reply-To: <283778.rc1467017800@nixpkgs.nixlore.dev>
References: <283778@nixpkgs.nixlore.dev> <283778.rc1467017800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283778#discussion_r1467305072
X-GitHub-Login: linsui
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

Yes. This ensures that the setting takes effect. If it's not locked, it can be overrided by the user settings and serves only as a default value.
