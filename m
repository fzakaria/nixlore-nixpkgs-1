From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}.vmr: switch CDN URL
Date: Thu, 26 Dec 2024 03:29:16 +0000
Message-ID: <367825.rc1897592461@nixpkgs.nixlore.dev>
In-Reply-To: <367825.rc1896904658@nixpkgs.nixlore.dev>
References: <367825@nixpkgs.nixlore.dev> <367825.rc1896904658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367825#discussion_r1897592461
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
> @@ -129,6 +129,7 @@ writeScript "update-dotnet-vmr.sh" ''
>                map(select(.PrivateSourceBuiltArtifactsUrl))
>                | .[] | .PrivateSourceBuiltArtifactsUrl' eng/Versions.props)
>        fi
> +      artifactsUrl="''${artifactsUrl/dotnetcli.azureedge.net/builds.dotnet.microsoft.com}"

Given they won't use these URLs ever again, I don't know if it is really temporary.

They said they don't know for how long they'll be able to use the `*.azureedge.net` domain for.
