From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Mon, 30 Sep 2024 00:03:05 +0000
Message-ID: <345265.rc1780211052@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc1780086390@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc1780086390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1780211052
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12306,7 +12306,8 @@ with pkgs;
>  
>    signal-cli = callPackage ../applications/networking/instant-messengers/signal-cli { };
>  
> -  inherit (callPackage ../applications/networking/instant-messengers/signal-desktop {}) signal-desktop signal-desktop-beta;
> +  inherit (callPackage ../applications/networking/instant-messengers/signal-desktop {})
> +    signal-desktop signal-desktop-beta signal-desktop-apple-emoji signal-desktop-beta-apple-emoji;

That would result in the copyright‐violating `.deb` being cached on `cache.nixos.org` for the cleaned package which is not okay; unfortunately it has to be cleaned in the same derivation as the download due to the fact that every distribution Hydra builds gets cached.

Sorry for not reviewing this yet, was busy all day. I will try to take a closer look tomorrow.
