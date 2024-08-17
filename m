From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 12:12:45 +0000
Message-ID: <335277.rc1720767906@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720508841@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720508841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720767906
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

I like that, as currently modeled, if you ask for `tinyxxd`, you get `tinyxxd`, and if you ask for `xxd`, you get something that fulfills the role of `xxd`. The symmetry with `vim.xxd` is also (IMO) great.

I agree that basically nobody is going to install `tinyxxd`, and that everybody will use the redirector in `unixtools`. _That's_ where the logic that you're talking about -- "I want an xxd, dang it" -- really holds.

I'll stew on it. Still in the boat of keeping it as is though.
