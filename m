From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Tue, 05 Mar 2024 01:01:19 +0000
Message-ID: <292494.rc1511994061@nixpkgs.nixlore.dev>
In-Reply-To: <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1511994061
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  postInstall =
> +  let
> +    makeWrapperArgs = ''
> +      --set MANCHA_CHA $out/bin/cha \
> +      --set MANCHA_MAN ${man}/bin/man \
> +      --prefix MANPATH : $out/share/man:$(${man}/bin/man -w)

this embeds the value of MANPATH during compilation, which doesn't seem like what you would want, expecially since it doesn't seem like it gets set to anything anyways.

maybe look into how fish_update_completions works, since that also involves searching manpages?

this might end up requiring a patch to work on nixos.
