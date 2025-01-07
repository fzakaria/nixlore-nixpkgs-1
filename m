From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maskprocessor: init at 0.73
Date: Tue, 07 Jan 2025 15:30:41 +0000
Message-ID: <371349.rc1905630378@nixpkgs.nixlore.dev>
In-Reply-To: <371349.patch.d4b5a6b19cba@nixpkgs.nixlore.dev>
References: <371349@nixpkgs.nixlore.dev> <371349.patch.d4b5a6b19cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371349#discussion_r1905630378
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maskprocessor/package.nix b/pkgs/by-name/ma/maskprocessor/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin [ gcc ];
> +
> +  buildPhase = ''
> +    cd src/
> +    make
> +  '';

The upstream makefile is very poorly written, might as well write your own compilation command directly, e.g. `$CC -o mp src/mp.c`
