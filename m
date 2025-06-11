From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Wed, 11 Jun 2025 08:25:38 +0000
Message-ID: <379994.rc2139523529@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2138637812@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2138637812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2139523529
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    libsoup_3
> +    matugen
> +    networkmanager
> +    pywal
> +    swww
> +    upower
> +    wireplumber
> +    wl-clipboard

Most of it is optional: https://hyprpanel.com/getting_started/installation.html

But I guess for a good OOTB experience (for the default config to work fully) all of them need to be included ([upstream flake](https://github.com/Jas-SinghFSU/HyprPanel/blob/20532ee760fdf492afcf987ae091497a37878197/flake.nix#L28) also does this). Maybe split into hyperpanel and hyprpanelFull? Only difference being which runtime deps get pulled in?
