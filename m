From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lime3ds: remove; azahar: init at 2120.1
Date: Sat, 22 Mar 2025 23:11:37 +0000
Message-ID: <392184.rc2008969064@nixpkgs.nixlore.dev>
In-Reply-To: <392184.rc2008963666@nixpkgs.nixlore.dev>
References: <392184@nixpkgs.nixlore.dev> <392184.rc2008963666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392184#discussion_r2008969064
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +      hash = "sha256-mwfI7fTx9aWF/EjMW3bxoz++A+6ONbNA70tT5nkhDUU=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Fix file not found when looking in var/empty instead of opt
> +    mkdir externals/dynarmic/src/dynarmic/ir/var
> +    ln -s ../opt externals/dynarmic/src/dynarmic/ir/var/empty

It's a bug in the compilation process that tries to access this strange path, it's been in the citra build previously and I couldn't resolve it. I edited the comment to make it clearer.
