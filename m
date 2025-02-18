From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Tue, 18 Feb 2025 15:06:17 +0000
Message-ID: <381484.rc1959939455@nixpkgs.nixlore.dev>
In-Reply-To: <381484.patch.383ceb66d1f0@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev> <381484.patch.383ceb66d1f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#discussion_r1959939455
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -89,39 +90,82 @@ let
> [...]
> +            };
> +          }))
> +        ]).unwrapped.overrideAttrs
> +          (old: {
> +            name = overlay.unwrapped.name;
> +            # resolve symlinks so DOTNET_ROOT is self-contained
> +            postBuild = ''
> +              mv "$out"/share/dotnet{,~}

I did this for now to fix the F# problem and to avoid pulling both dependencies into the closure.

I didn't want to change the behaviour or interface of `combinePackages` just yet.
