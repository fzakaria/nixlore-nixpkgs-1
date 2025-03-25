From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.22.1 -> 0.25.0
Date: Tue, 25 Mar 2025 06:50:24 +0000
Message-ID: <392288.rc2011433408@nixpkgs.nixlore.dev>
In-Reply-To: <392288.rc2010998085@nixpkgs.nixlore.dev>
References: <392288@nixpkgs.nixlore.dev> <392288.rc2010998085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392288#discussion_r2011433408
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -31,20 +31,25 @@ buildGoModule rec {
> [...]
> -    "-X main.version=${version}"
> +    "-X github.com/simulot/immich-go/app.Version=${version}"
>    ];
>  
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +    mkdir -p $HOME
> +  '';

Thanks for the reference! How could I have found this hook by myself?
