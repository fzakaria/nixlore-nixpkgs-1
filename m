From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Sat, 25 May 2024 03:06:40 +0000
Message-ID: <313358.rc1614292889@nixpkgs.nixlore.dev>
In-Reply-To: <313358.rc1613296469@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.rc1613296469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1614292889
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -4,6 +4,7 @@
>  , bash-completion
>  , pkg-config
>  , perl
> +, withPython ? true, python3

Hmm, I was thinking more along the lines of a user on a nonstandard `buildPlatform` compiling it themselves. For the purposes of Hydra it does indeed make no difference since we default the setting to `true` and don't override it to `false` anywhere. I feel like it's just a general good practice to provide the option to not pull in an entire language ecosystem as a build dependency since upstream made the bindings optional, although I recognise that this is less applicable with python being so ubiquitous that it's probably getting pulled in somewhere else anyway. If you still want it, I can go ahead and make it unconditional.
