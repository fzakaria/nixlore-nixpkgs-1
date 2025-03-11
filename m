From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix various blocking haskell packages
Date: Tue, 11 Mar 2025 12:48:10 +0000
Message-ID: <388510.rc1989191095@nixpkgs.nixlore.dev>
In-Reply-To: <388510.patch.84990cbb5011@nixpkgs.nixlore.dev>
References: <388510@nixpkgs.nixlore.dev> <388510.patch.84990cbb5011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388510#discussion_r1989191095
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2736,6 +2737,12 @@ self: super: {
> [...]
>      }))
>    ];
> +
> +  # jailbreak to allow deepseq >= 1.5, https://github.com/jumper149/blucontrol/issues/3
> +  blucontrol = doJailbreak super.blucontrol;
> +
> +  # jailbreak to allow rerefined >=0.7.0, https://github.com/raehik/binrep/issues/12
> +  binrep = doJailbreak super.binrep;

should be good to remove next time Hackage pin is updated (binrep-1.1.0 uploaded 2025-03-11T12:11:30Z)
