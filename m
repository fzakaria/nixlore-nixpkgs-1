From: "brenix" <brenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: fix build failure with shell completion
Date: Tue, 16 Jul 2024 03:10:54 +0000
Message-ID: <326008.rc1678695527@nixpkgs.nixlore.dev>
In-Reply-To: <326008.rc1671810152@nixpkgs.nixlore.dev>
References: <326008@nixpkgs.nixlore.dev> <326008.rc1671810152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326008#discussion_r1678695527
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doppler/package.nix b/pkgs/by-name/do/doppler/package.nix
> @@ -26,8 +27,10 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

Moved it down
