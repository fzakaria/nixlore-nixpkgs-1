From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Tue, 01 Oct 2024 00:39:50 +0000
Message-ID: <345265.rc1781984009@nixpkgs.nixlore.dev>
In-Reply-To: <345265.rc1781833679@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev> <345265.rc1781833679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#discussion_r1781984009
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

Hmm, the point about `nix-update` is a good one. It should really take an expression. cc @Mic92 any suggestions for how to handle cases where package feature flags need separate updates?

I won’t block this on that since it seems tricky to solve, and good point about the overrides. Would still like to hear feedback from other Signal maintainers though (cc @teutat3s?).

(I wish we built Signal from source so that it wasn’t so awkward to update and patch…)
