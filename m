From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Fri, 23 Aug 2024 13:29:30 +0000
Message-ID: <335277.rc1728981036@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720508841@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720508841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1728981036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  postInstall = ''
> +    mkdir -p $xxd/bin
> +    ln -s $out/bin/tinyxxd $xxd/bin/xxd
> +  '';

Multiple outputs can complicate things. We should just use the $out output here unless we have a good reason that this isn't enough.
