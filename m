From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:07:59 +0000
Message-ID: <335277.rc1736435639@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720508841@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720508841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1736435639
X-GitHub-Login: philiptaron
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

I caved and made it export `xxd` from the main derivation output.
