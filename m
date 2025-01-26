From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: correct versionCheckHook use
Date: Sun, 26 Jan 2025 16:03:45 +0000
Message-ID: <376275.rc1929809112@nixpkgs.nixlore.dev>
In-Reply-To: <376275.rc1929234079@nixpkgs.nixlore.dev>
References: <376275@nixpkgs.nixlore.dev> <376275.rc1929234079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376275#discussion_r1929809112
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -25,7 +30,10 @@ buildGoModule rec {
>      "-w"
>    ];
>  
> -  nativeInputChecks = [
> +  # FIXME: error when running `env -i gollama`:
> +  # "Error initializing logging: $HOME is not defined"

Not due to `env --ignore-environment`
