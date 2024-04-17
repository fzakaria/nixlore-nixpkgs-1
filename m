From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bite: init at 0.2.1
Date: Wed, 17 Apr 2024 16:40:42 +0000
Message-ID: <304829.rc1569146903@nixpkgs.nixlore.dev>
In-Reply-To: <304829.patch.1601b06d6305@nixpkgs.nixlore.dev>
References: <304829@nixpkgs.nixlore.dev> <304829.patch.1601b06d6305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304829#discussion_r1569146903
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bite/package.nix b/pkgs/by-name/bi/bite/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      wayland
> +    ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/${pname}" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"

This is strongly discouraged. Please try `runtimeDependencies` with `autoPatchelfHook`.
https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook

Also not all of `buildInputs` are needed in `LD_LIBRARY_PATH`? 

Also don't wrap output binary two times :(
