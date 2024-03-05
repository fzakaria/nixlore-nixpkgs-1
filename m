From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Tue, 05 Mar 2024 07:34:24 +0000
Message-ID: <292494.rc1512252756@nixpkgs.nixlore.dev>
In-Reply-To: <292494.rc1511994061@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.rc1511994061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1512252756
X-GitHub-Login: jtbx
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

Yeah I'm pretty sure it will, I'll try to work on a patch for it. mancha has some weird heuristics in this area so I'll probably send the patch upstream, thanks for pointing this out.
