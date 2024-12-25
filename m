From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: fix build with GCC14 and on darwin
Date: Wed, 25 Dec 2024 23:18:42 +0000
Message-ID: <368183.rc1897501763@nixpkgs.nixlore.dev>
In-Reply-To: <368183.patch.5b8caa6cc636@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev> <368183.patch.5b8caa6cc636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183#discussion_r1897501763
X-GitHub-Login: paparodeo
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

is this something specific to your machine? it's been fine on hydra and I also haven't seen this failure.
https://hydra.nixos.org/job/nixpkgs/trunk/gitstatus.aarch64-darwin

FWIW unvendoring fixes the clang build -- older zlibs don't compile with clang-19 and darwin
