From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}.vmr: switch CDN URL
Date: Fri, 27 Dec 2024 18:38:28 +0000
Message-ID: <367825.rc1898664486@nixpkgs.nixlore.dev>
In-Reply-To: <367825.rc1896904658@nixpkgs.nixlore.dev>
References: <367825@nixpkgs.nixlore.dev> <367825.rc1896904658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367825#discussion_r1898664486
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

True, I was thinking more of previous versions but we don't need to keep supporting those now that I think of it.
