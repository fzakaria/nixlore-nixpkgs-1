From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] postgresql: Implement automatic extension preloading
Date: Fri, 27 Sep 2024 12:52:04 +0000
Message-ID: <334365.rc1778574906@nixpkgs.nixlore.dev>
In-Reply-To: <334365.patch.5bd833d99a11@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev> <334365.patch.5bd833d99a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365#discussion_r1778574906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -379,12 +379,28 @@ in
> [...]
> +        description = ''
> +          Whether to automatically load plugins from the `extraPlugins` list into shared_preload_libraries.
> +        '';
> +      };
> +
> +      finalSettings = mkOption {
> +        type = types.anything;
> +        readOnly = true;

This should probably set internal, right?
