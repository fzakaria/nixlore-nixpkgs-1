From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_12: init
Date: Fri, 19 Apr 2024 21:24:29 +0000
Message-ID: <305395.rc1572973292@nixpkgs.nixlore.dev>
In-Reply-To: <305395.rc1572968410@nixpkgs.nixlore.dev>
References: <305395@nixpkgs.nixlore.dev> <305395.rc1572968410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305395#discussion_r1572973292
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.12.nix b/pkgs/development/compilers/zig/0.12.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  postBuild = ''
> +    stage3/bin/zig run ../tools/docgen.zig -- ../doc/langref.html.in langref.html --zig $PWD/stage3/bin/zig
> +  '';
> +
> +  postInstall = ''
> +    install -Dm444 -t $doc/share/doc/zig-$version/html langref.html

Done
