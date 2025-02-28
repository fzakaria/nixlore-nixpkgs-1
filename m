From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Fri, 28 Feb 2025 17:43:04 +0000
Message-ID: <384740.rc1975802710@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1974056155@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1974056155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1975802710
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin
> +    cp -r rooarr-bin/* $out/lib/
> +
> +    # Remove bundled dynamic libraries
> +    rm -f $out/lib/*.so*

Hm, that's odd. It says it can _find_ the plugins but not load them:

> Could not load the Qt platform plugin "wayland" in "" even though it was found.

I'm not super familiar with Qt apps but maybe you need another environment variable?

Also, I remember now that there's a couple `.so` files that I couldn't find substitutes for in Nixpkgs, like `libcastleengine.so` IIRC. Maybe you need to delete those?

It's probably fine to just keep the `.so` files in the distribution at least for now, if it's too annoying to figure out how to get it working without them.
