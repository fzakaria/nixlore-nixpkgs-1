From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Fri, 20 Jun 2025 19:41:28 +0000
Message-ID: <379994.rc2159572191@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2138637812@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2138637812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2159572191
X-GitHub-Login: PerchunPak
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

Well, hyprpanel has a tendency to silently fail. Here is an example when swww is not installed (from `journalctl --user -u hyprpanel`

```
swww is not installed, cannot start daemon
```

The same also goes for screen recording and probably everything else

I would rather force users to have bloat on their system (hyprpanel is bloated by design) then read through journalctl to find the required dependencies
