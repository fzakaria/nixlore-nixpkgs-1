From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Sat, 21 Jun 2025 13:06:46 +0000
Message-ID: <379994.rc2160033708@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2138637812@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2138637812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2160033708
X-GitHub-Login: DADA30000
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

> > That way, less maintaince problems, and we don't lose cache.
> 
> That is not user-friendly at all
> 
> Again, it is hard to find required dependencies for a feature you want, and you can achieve the same by overriding `dependencies` with an empty list. Forcing users to specify all dependencies is extremely user-unfriendly, just look at how many dependencies there are.

Just look at the AUR package for hyprpanel https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ags-hyprpanel-git, it doesn't include all those runtime dependencies, and it seems users don't complain
And NixOS isn't user friendly at all in my experience, it's more like arch, even harder because of lack of good documentation/guides, you still need to like read at least beginning of docs of the project that you want to use, so I don't see any point in making it "user-friendly", better to make it working by itself, and not make it break because swww build is broken (or some other utility), and also just document those runtime dependencies in hyprpanel nixos installation guide
Also by overriding AFAIK cache is lost, you need then to rebuild whole package by yourself, which is more annoying to me
Best option I guess is to make unwrapped and wrapped version with dependencies IMO, just like it's usually done with firefox and other stuff (even though for different reasons).
