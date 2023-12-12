From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: fix dotnet linking
Date: Tue, 12 Dec 2023 14:27:54 +0000
Message-ID: <272842.rc1424072905@nixpkgs.nixlore.dev>
In-Reply-To: <272842.patch.33207dd7fcb3@nixpkgs.nixlore.dev>
References: <272842@nixpkgs.nixlore.dev> <272842.patch.33207dd7fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272842#discussion_r1424072905
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -201,7 +199,8 @@ rec {
>              --replace-needed libcrypt.so.1 libcrypt.so
>  
>            for dir in lib/ReSharperHost/linux-*; do
> -            ln -s ${dotnet-sdk_7} $dir/dotnet
> +            rm -rf $dir/dotnet
> +            ln -s ${dotnet-sdk_8} $dir/dotnet

As mentioned I'd keep this at sdk_7 since this is what Rider seems to be shipping with. Who knows if sdk_8 works subtly different and breaks certain functionality in the IDE.

Otherwise this looks good to me now, thanks for making all the changes!
