From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvmd: init at 23.4.0
Date: Sat, 20 Jul 2024 21:57:52 +0000
Message-ID: <303758.rc1685542093@nixpkgs.nixlore.dev>
In-Reply-To: <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
References: <303758@nixpkgs.nixlore.dev> <303758.patch.c719f6479720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303758#discussion_r1685542093
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gv/gvmd/package.nix b/pkgs/by-name/gv/gvmd/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    p11-kit
> +    postgresql
> +    gpgme
> +  ];
> +
> +  strictDeps = true;
> +
> +  prePatch = ''

It's usual to order items by phases order, which is the execution order of hooks. See [phases order](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases). Errors also happens in sequence when following phases order.

`prePatch` is patch phase.
`strictDeps`, `cmakeFlags` is configure phase.
