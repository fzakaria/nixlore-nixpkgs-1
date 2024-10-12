From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Sat, 12 Oct 2024 14:26:21 +0000
Message-ID: <346281.rc1797710462@nixpkgs.nixlore.dev>
In-Reply-To: <346281.rc1797344296@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.rc1797344296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797710462
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +      "-DBUILD_SHARED_LIBS:BOOL=false"
> +    ];
> +  });
> +
> +  xdp-tools' = xdp-tools.overrideAttrs (old: {
> +    postInstall = ''
> +      # Drop unfortunate references to glibc.dev/include at least from $lib
> +      nuke-refs "$lib"/lib/bpf/*.o

Alright, I'll incorporate that into the PR as well when I get around to making it. For the time being it's still necessary to override `postInstall` to `""` in this package so the static libs aren't removed.

I'll make the PR change xdp-tools' `postInstall` to work similarly to [SDL2's](https://github.com/NixOS/nixpkgs/blob/54cce652cb480258b12f15b2915e7a6c79ac51ae/pkgs/development/libraries/SDL2/default.nix#L185-L189), after which only the `dontDisableStatic` line will be necessary in VPP.
