From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sat, 16 Mar 2024 10:52:56 +0000
Message-ID: <292993.rc1527151792@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518830714@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518830714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1527151792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +      (substituteAll {
> +        src = ./patches/locale-binary-path.patch;
> +        locale = "${if stdenv.isDarwin then darwin.adv_cmds else lib.getBin stdenv.cc.libc}/bin/locale";
> +      })
> +
> +    ] ++ lib.optionals stdenv'.hostPlatform.isMusl (
> +      map fetchurl (lib.attrValues muslPatches)

> `fetchurl` was used because those patches are static files from AlpineLinux. On the other hand, `fetchpatch` is recommended when the patch is generated dynamically #240141

Thanks for the explanation. I think we should keep using `fetchurl` then.

I added a commit to this PR with a comment mentioning fetchurl is used on purpose and linking to that issue. Will drop the commit to change it to fetchpatch in the next PR.
