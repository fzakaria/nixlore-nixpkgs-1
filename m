From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Sun, 29 Sep 2024 22:30:26 +0000
Message-ID: <345265.rc1780193177@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc1780086390@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc1780086390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1780193177
X-GitHub-Login: dotlambda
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

How about you introduce a new variable `cleanedSrc` that unpacks the deb and, if apple-emoji is false, replaces the font.
That way we don't need two different hashes.
Also don't forget to make the apple emoji version unfree.
