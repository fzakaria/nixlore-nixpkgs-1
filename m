From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit installer iso binary bootstraps
Date: Tue, 03 Jun 2025 20:34:48 +0000
Message-ID: <413539.rc2124876294@nixpkgs.nixlore.dev>
In-Reply-To: <413539.rc2123482633@nixpkgs.nixlore.dev>
References: <413539@nixpkgs.nixlore.dev> <413539.rc2123482633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413539#discussion_r2124876294
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -863,6 +863,18 @@ in
>        )
>      ];
>  
> +    nixpkgs.config.allowNonSource = false;
> +    nixpkgs.config.allowNonSourcePredicate =

I think this regression is not an issue. Users are already expected to add `allowUnfree = true;` to their ISOs if that's what they want. I see no reason that shouldn't be the case with `allowNonSource`. Yes, it will require people to add the setting to their configs, but it will be an obvious eval error not a silent confusion. The bigger question is whether we want this at all, which I will address in another comment.
