From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Mon, 30 Sep 2024 23:19:30 +0000
Message-ID: <345265.rc1781901483@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc1781833679@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc1781833679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781901483
X-GitHub-Login: stephen-huan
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

> I think the filename should match the package name here.

Changed.

> However, I personally think it would be better to support the standard `.override` interface here rather than exposing aliases. 

I agree, but I don't see how to get `nix-update` to update `signal-desktop.override { withUnfree = true; }` since it only takes attributes. Your tip allows for overriding, but I'm not sure how it addresses this.

> To solve the issue with that you brought up, I think you could perhaps instead do something like `signal-desktop = callPackage ({ withUnfree ? false }: if withUnfree then callPackage … else callPackage …)`? I’m not sure how that would work in terms of overriding `signal-desktop`’s dependencies, though.

Implemented this, but I still have the aliases solely for `nix-update` to find it. I agree that this is a bit awkward. About overriding dependencies, I'm not sure this changes much as there was already indirection. That is, we went from

```nix
nix-repl> legacyPackages.x86_64-linux.signal-desktop.override.__functionArgs
{ callPackage = false; }
```

to 

```nix
nix-repl> legacyPackages.x86_64-linux.signal-desktop.override.__functionArgs
{ withUnfree = true; }
```
