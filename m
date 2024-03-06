From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Wed, 06 Mar 2024 19:00:39 +0000
Message-ID: <292494.rc1515000206@nixpkgs.nixlore.dev>
In-Reply-To: <292494.rc1511994061@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.rc1511994061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1515000206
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

Ah you're right, unsetting MANPATH actually fixes the problem. Now mancha can find system manuals on NixOS but it doesn't know where to find the manual for cha and mancha, I'll have to come up with a patch for that.

Thanks for the info! :)
