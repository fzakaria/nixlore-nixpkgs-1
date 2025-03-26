From: "mymindstorm" <mymindstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Wed, 26 Mar 2025 03:38:32 +0000
Message-ID: <393262.rc2013336518@nixpkgs.nixlore.dev>
In-Reply-To: <393262.rc2013330510@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.rc2013330510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2013336518
X-GitHub-Login: mymindstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook3
> +    gobject-introspection
> +  ];

I'm not too clear on the difference as well. My understanding is that `dependencies` are for dependencies of the python code and are more invasive than `nativeBuildInputs`. E.g. if I move `nmap` to `nativeBuildInputs` it will throw an error. Because of that, I tried to limit my use of `dependencies` as much as possible.
