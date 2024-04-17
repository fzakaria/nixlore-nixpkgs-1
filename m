From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Wed, 17 Apr 2024 17:36:23 +0000
Message-ID: <304603.rc1569218910@nixpkgs.nixlore.dev>
In-Reply-To: <304603.patch.b81e02613c57@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.patch.b81e02613c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1569218910
X-GitHub-Login: Aleksanaa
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

This is strongly discouraged. Please try runtimeDependencies with autoPatchelfHook.
[nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook](https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook)

Also not all of buildInputs are needed in LD_LIBRARY_PATH?
