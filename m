From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: fix build with GCC14 and on darwin
Date: Thu, 26 Dec 2024 06:34:33 +0000
Message-ID: <368183.rc1897676854@nixpkgs.nixlore.dev>
In-Reply-To: <368183.rc1897501763@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev> <368183.rc1897501763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183#discussion_r1897676854
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
> @@ -72,7 +80,9 @@ stdenv.mkDerivation rec {
>      git
>      zsh
>    ];
> -  doInstallCheck = true;
> +  # On darwin:
> +  # "zsh compinit: insecure directories, run compaudit for list."
> +  doInstallCheck = stdenv.hostPlatform.isLinux;

> I built it and it failed for you. so there is either an issue with your machine or mine.

As adding the `-d` flag to `zsh` fixes the build on my mac I suspect its a sandboxing issue. So I guess the issue was my machine ;-)

As adding `-d` flag doesn't cause an issue with the other builds and it fixes issues with sandboxed environments, I'd leave it
