From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime-cli: disable check on darwin
Date: Tue, 11 Feb 2025 10:43:36 +0000
Message-ID: <381044.rc1950614792@nixpkgs.nixlore.dev>
In-Reply-To: <381044.patch.899eeb92a930@nixpkgs.nixlore.dev>
References: <381044@nixpkgs.nixlore.dev> <381044.patch.899eeb92a930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381044#discussion_r1950614792
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wakatime-cli/package.nix b/pkgs/by-name/wa/wakatime-cli/package.nix
> @@ -25,6 +26,11 @@ buildGoModule rec {
>      "-w"
>      "-X github.com/wakatime/wakatime-cli/pkg/version.Version=${version}"
>    ];
> +
> +  # dial tcp 127.0.0.1:51272: connect: operation not permitted
> +  # and goroutine 33 [IO wait, 10 minutes] on darwin
> +  doCheck = !stdenv.hostPlatform.isDarwin;

Does `__darwinAllowLocalNetworking = true;` fix this?
