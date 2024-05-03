From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Fri, 03 May 2024 15:16:27 +0000
Message-ID: <269042.rc1589348275@nixpkgs.nixlore.dev>
In-Reply-To: <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1589348275
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    cp "packagefiles/tree-sitter-ini/meson.build" tree-sitter-ini
> +
> +    cp -R --no-preserve=mode,ownership ${tree-sitter-meson} tree-sitter-meson
> +    cp "packagefiles/tree-sitter-meson/meson.build" tree-sitter-meson
> +  )'';
> +
> +  postPatch = ''
> +    substituteInPlace subprojects/muon/include/compilers.h \

I would use `--replace-fail` here and everywhere else.
