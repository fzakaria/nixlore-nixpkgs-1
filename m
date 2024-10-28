From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.sqlite-lua: fix sqlite_clib_path path; add nvimRequireCheck
Date: Mon, 28 Oct 2024 10:58:07 +0000
Message-ID: <351758.rc1818846995@nixpkgs.nixlore.dev>
In-Reply-To: <351758.patch.ed85bb43e895@nixpkgs.nixlore.dev>
References: <351758@nixpkgs.nixlore.dev> <351758.patch.ed85bb43e895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351758#discussion_r1818846995
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2008,20 +2008,23 @@ in
> [...]
> -    passthru = oa.passthru // {
> -      initLua = ''vim.g.sqlite_clib_path = "${sqlite.out}/lib/libsqlite3${stdenv.hostPlatform.extensions.sharedLibrary}"'';
> -    };
> -  });
> +      passthru = oa.passthru // {
> +        initLua = ''vim.g.sqlite_clib_path = "${libsqlite}"'';
> +      };
> +      nvimRequireCheck = "sqlite";

@GaetanLepage just FIY, the check doesn't check it can load the library so it's a false sense of security.
