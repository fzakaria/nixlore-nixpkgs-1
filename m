From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: use pandoc 3.5
Date: Fri, 22 Nov 2024 01:39:11 +0000
Message-ID: <357687.rc1853168081@nixpkgs.nixlore.dev>
In-Reply-To: <357687.patch.2c034c521677@nixpkgs.nixlore.dev>
References: <357687@nixpkgs.nixlore.dev> <357687.patch.2c034c521677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357687#discussion_r1853168081
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1943,6 +1943,27 @@ self: super: {
> [...]
> +      doclayout = self.doclayout_0_5;
> +      pandoc = self.pandoc_3_5;
> +      pandoc-lua-engine = self.pandoc-lua-engine_0_3_3.overrideScope (
> +        self: super: {
> +          hslua-module-doclayout = self.hslua-module-doclayout_1_2_0;
> +          lpeg = self.lpeg_1_1_0;
> +        }
> +      );

afaict you can flatten this. Just override hslua-module-doclayout in the outer overrideScope and drop the inner overrideScope.
