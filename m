From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 13:12:11 +0000
Message-ID: <292993.rc1518847505@nixpkgs.nixlore.dev>
In-Reply-To: <292993.rc1518830714@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.rc1518830714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518847505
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

Ah, good catch. It seems like the hashes do indeed change, will put that into the next PR with the rebuild-causing-cleanups.
