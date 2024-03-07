From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: 0.10.0 -> 0.13.2
Date: Thu, 07 Mar 2024 14:13:37 +0000
Message-ID: <294054.rc1516222333@nixpkgs.nixlore.dev>
In-Reply-To: <294054.patch.77f34ccf4d7f@nixpkgs.nixlore.dev>
References: <294054@nixpkgs.nixlore.dev> <294054.patch.77f34ccf4d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294054#discussion_r1516222333
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
> @@ -42,11 +42,8 @@ buildGoModule rec {
> [...]
> -    # networking required to fetch alpine-keys
> -    # pulled out into a separate library next release
> -    "-skip=TestInitDB"
> -    # fails to build image on read-only filesystem
> -    "-skip=TestPublish"
> +    # fails to run on read-only filesystem
> +    "-skip=(TestPublish|TestBuild|TestTarFS)"
>    ];

Im surprised having multiple `-skip` flags seemed to work in the past (how else did https://github.com/NixOS/nixpkgs/pull/254074 get merged?), because it wouldn't work when I was bumping the version
