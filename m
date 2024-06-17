From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add missing subcommand `trace`
Date: Mon, 17 Jun 2024 19:22:36 +0000
Message-ID: <320321.rc1643333780@nixpkgs.nixlore.dev>
In-Reply-To: <320321.patch.a2f07442f70e@nixpkgs.nixlore.dev>
References: <320321@nixpkgs.nixlore.dev> <320321.patch.a2f07442f70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320321#discussion_r1643333780
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
> @@ -21,17 +22,11 @@ buildGoModule rec {
> [...]
> -    "-w"
> -    "-X github.com/daeuniverse/dae/cmd.Version=${version}"
> -    "-X github.com/daeuniverse/dae/common/consts.MaxMatchSetLen_=64"
> -  ];
> -
> -  preBuild = ''
> +  buildPhase = ''
>      make CFLAGS="-D__REMOVE_BPF_PRINTK -fno-stack-protector -Wno-unused-command-line-argument" \

runHook preBuild
runHook postBuild
