From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add linux support, clean up
Date: Wed, 09 Jul 2025 22:10:30 +0000
Message-ID: <423575.rc2196089294@nixpkgs.nixlore.dev>
In-Reply-To: <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
References: <423575@nixpkgs.nixlore.dev> <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423575#discussion_r2196089294
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -46,13 +43,10 @@ let
> [...]
>      };
>  
> -    patches = [
> -      (replaceVars ./darwin-build-fixes.patch {
> -        sdkVersion = apple-sdk_14.version;
> -      })
> -    ];
> -

I removed the newly added patch in favor of just using `xcbuild`.

I can revert this change, but I think it's better if we try to patch as few things as possible. (Even if we get two extra build-time deps)
