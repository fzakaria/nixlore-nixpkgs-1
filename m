From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Thu, 05 Dec 2024 13:03:04 +0000
Message-ID: <361563.rc1871350244@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870196006@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870196006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1871350244
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -220,6 +220,29 @@ netcore_target_packages () {
> [...]
> +        pkgs+=(
> +            "Microsoft.WindowsDesktop.App.Runtime.$rid"
> +        )
> +    fi
> +
> +    generate_package_list "$version" '      ' "${pkgs[@]}"
> +}
> +

This seems like a reasonable use for it, and nixpkgs does support cross compilation to windows with stdenv.  It also helped find some bugs in dotnet cross-compilation (host/target RID confusion, etc).
