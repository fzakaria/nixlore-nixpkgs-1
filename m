From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: fix build with GCC14 and on darwin
Date: Thu, 26 Dec 2024 06:08:39 +0000
Message-ID: <368183.rc1897662026@nixpkgs.nixlore.dev>
In-Reply-To: <368183.rc1897501763@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev> <368183.rc1897501763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183#discussion_r1897662026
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

> > so perhaps you have a `zshenv` or `zshrc` which is causing the issue? I don't think this test should get disabled as it should run on hydra.
> 
> Maybe, but your original PR didn't finish evaluating for aarch64-Darwin and did not (yet) get build.

I built it and it failed for you. so there is either an issue with your machine or mine.

> Can you point me to the hydra url which did build your PR?

hydra has not built my PR but it build fine before the llvm-19 merge. please try to diagnose why your machine is failing before assuming that all machines fail. one thing to try is to see if you have the same problem when building before staging-next merged when hydra was successful.

additionally, it seems quite unlikely that dynamically linking to nixpkgs zlib rather than statically using the vendored zlib is causing your issues -- so the onus is on you to show that it is.

thanks.
