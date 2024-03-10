From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 10 Mar 2024 11:51:57 +0000
Message-ID: <292993.rc1518830714@nixpkgs.nixlore.dev>
In-Reply-To: <292993.patch.01444957bad7@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.patch.01444957bad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1518830714
X-GitHub-Login: Ma27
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

I'm wondering why this was `fetchurl` in the first place, maybe we should switch back to `fetchpatch`. You should check if the hashes are different then.
If so, this needs to go to a follow-up PR.
