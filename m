From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Sat, 21 Jun 2025 11:55:55 +0000
Message-ID: <379994.rc2160017586@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2138637812@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2138637812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2160017586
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

Well a single flag, or a list that can be changed with override (like runtimeDependencies), and then simple if check with ++ should be enough
Or we can just make 2 packages, one with (kind of optional runtime) dependencies, one without them
We can combine these options, make a package without dependencies with the flag/list, then make second package that calls that initial package with override.
But I personally think it's better to make barebones package, that just builds, then in hyprpanel documentation just mention that it requires certain runtime dependencies that just need to be installed.
That way, less maintaince problems, and we don't lose cache.
