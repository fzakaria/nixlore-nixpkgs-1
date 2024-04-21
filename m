From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Sun, 21 Apr 2024 03:54:04 +0000
Message-ID: <304603.rc1573590762@nixpkgs.nixlore.dev>
In-Reply-To: <304603.rc1569218910@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.rc1569218910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1573590762
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    xorg.libXi
> +    xorg.libX11
> +  ];
> +  nativeBuildInputs = [ makeWrapper pkg-config ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/aphorme \
> +      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}

> This is strongly discouraged.

~~Where is this discouraged, and why?~~ Edit: I missed that this was wrapping `LD_LIBRARY_PATH`, I agree that is discouraged.
