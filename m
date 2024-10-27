From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Sun, 27 Oct 2024 02:11:55 +0000
Message-ID: <348756.rc1817965110@nixpkgs.nixlore.dev>
In-Reply-To: <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.patch.31e169d2be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1817965110
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    autogen
> +    autoconf
> +  ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./autogen.sh
> +    ./configure --prefix=$out --without-tls

Remove this and add `--without-tls` to `configureFlags`
Prefix among other flags (cross support etc) are added by mkderivation so overriding whole phases should be avoided
