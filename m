From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] postgresql: Implement automatic extension preloading
Date: Sun, 29 Sep 2024 08:53:11 +0000
Message-ID: <334365.rc1779989679@nixpkgs.nixlore.dev>
In-Reply-To: <334365.rc1778776391@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev> <334365.rc1778776391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365#discussion_r1779989679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -481,7 +497,29 @@ in
> [...]
> +            (builtins.filter (plugFilter: (plugFilter.passthru.shared_preload_library or null) != null)
> +              (cfg.extraPlugins { postgresql = cfg.package; })));
> +
> +        all_libs =
> +          (cfg.settings.shared_preload_libraries or [ ]) ++
> +          (if cfg.autoloadPlugins then found_libs else [ ]);
> +      in
> +      cfg.settings // {

That said, if you need assistance in implementing that, let me know!
