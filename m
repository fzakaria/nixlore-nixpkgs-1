From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Fri, 04 Jul 2025 12:40:26 +0000
Message-ID: <419026.rc2185270658@nixpkgs.nixlore.dev>
In-Reply-To: <419026.patch.d535e2846743@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev> <419026.patch.d535e2846743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#discussion_r2185270658
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -347,20 +341,12 @@ rec {
> [...]
> -              for dir in lib/ReSharperHost/linux-*; do
> -                rm -rf $dir/dotnet
> -                ln -s ${dotnet-sdk}/share/dotnet $dir/dotnet
> -              done
> -            )
> +            ${patchSharedLibs}
> +
> +            for dir in $out/rider/ReSharperHost/linux-*; do

This path was `$out/rider/lib/ReSharperHost/linux-*` before. Is the change intentional?

Could be related to https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3034879811

```suggestion
            for dir in $out/rider/lib/ReSharperHost/linux-*; do
```
