From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix various blocking haskell packages
Date: Tue, 11 Mar 2025 16:11:36 +0000
Message-ID: <388510.rc1989656236@nixpkgs.nixlore.dev>
In-Reply-To: <388510.rc1989191095@nixpkgs.nixlore.dev>
References: <388510@nixpkgs.nixlore.dev> <388510.rc1989191095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388510#discussion_r1989656236
X-GitHub-Login: mpscholten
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

Thanks, great, I'll drop the jailbreak from this PR 👍
