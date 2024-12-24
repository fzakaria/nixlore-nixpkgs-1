From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}.vmr: switch CDN URL
Date: Tue, 24 Dec 2024 18:08:22 +0000
Message-ID: <367825.rc1896904658@nixpkgs.nixlore.dev>
In-Reply-To: <367825.patch.3ffc71f08dd5@nixpkgs.nixlore.dev>
References: <367825@nixpkgs.nixlore.dev> <367825.patch.3ffc71f08dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367825#discussion_r1896904658
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
> @@ -129,6 +129,7 @@ writeScript "update-dotnet-vmr.sh" ''
>                map(select(.PrivateSourceBuiltArtifactsUrl))
>                | .[] | .PrivateSourceBuiltArtifactsUrl' eng/Versions.props)
>        fi
> +      artifactsUrl="''${artifactsUrl/dotnetcli.azureedge.net/builds.dotnet.microsoft.com}"

we should maybe leave a comment indicating this is temporary until the release tarballs are fixed?
