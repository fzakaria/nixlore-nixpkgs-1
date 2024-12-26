From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: fix build with GCC14 and on darwin
Date: Thu, 26 Dec 2024 05:56:14 +0000
Message-ID: <368183.rc1897655642@nixpkgs.nixlore.dev>
In-Reply-To: <368183.rc1897501763@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev> <368183.rc1897501763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183#discussion_r1897655642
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

> so perhaps you have a `zshenv` or `zshrc` which is causing the issue? I don't think this test should get disabled as it should run on hydra.

Maybe, but your original PR didn't finish evaluating for aarch64-Darwin and did not (yet) get build.

Can you point me to the hydra url which did build your PR?
