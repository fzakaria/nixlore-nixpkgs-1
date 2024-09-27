From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] postgresql: Implement automatic extension preloading
Date: Fri, 27 Sep 2024 15:10:37 +0000
Message-ID: <334365.rc1778776391@nixpkgs.nixlore.dev>
In-Reply-To: <334365.patch.5bd833d99a11@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev> <334365.patch.5bd833d99a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365#discussion_r1778776391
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

Why do we even need `finalSettings` here?
Can't we just set `settings.shared_preload_libraries` in the module?

Given that you used `lib.unique` below, we'll probably need a specialized type that does not only correct merging, but also applies `lib.unique` on top.
