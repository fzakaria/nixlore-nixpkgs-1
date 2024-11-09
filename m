From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 16:28:33 +0000
Message-ID: <354543.rc1835444917@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835444917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13185,9 +13183,7 @@ with pkgs;
>  
>    fira-code = callPackage ../data/fonts/fira-code { };
>    fira-code-symbols = callPackage ../data/fonts/fira-code/symbols.nix { };
> -  fira-code-nerdfont = nerdfonts.override {
> -    fonts = [ "FiraCode" ];
> -  };
> +  fira-code-nerdfont = nerd-fonts.fira-code;

Hmm maybe put this and the other alike changes in `aliases.nix`? Perhaps even with a `lib.warn`?
