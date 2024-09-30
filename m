From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Mon, 30 Sep 2024 22:01:07 +0000
Message-ID: <345265.rc1781833679@nixpkgs.nixlore.dev>
In-Reply-To: <345265.r2338675417@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.r2338675417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781833679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -10,4 +10,16 @@
>        platforms = [ "x86_64-linux" ];
>      };
>    });
> +  signal-desktop-apple-emoji =
> +    if hostPlatform.system == "aarch64-linux" then
> +      callPackage ./signal-desktop-aarch64_apple-emoji.nix { }
> +    else
> +      callPackage ./signal-desktop_apple-emoji.nix { };

I think the filename should match the package name here.

However, I personally think it would be better to support the standard `.override` interface here rather than exposing aliases. To solve the issue with that you brought up, I think you could perhaps instead do something like `signal-desktop = callPackage ({ withUnfree ? false }: if withUnfree then callPackage … else callPackage …)`? I’m not sure how that would work in terms of overriding `signal-desktop`’s dependencies, though.
