From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: fix cross compiler builds
Date: Thu, 03 Jul 2025 10:43:42 +0000
Message-ID: <422046.rc2182465282@nixpkgs.nixlore.dev>
In-Reply-To: <422046.patch.79303c7532e8@nixpkgs.nixlore.dev>
References: <422046@nixpkgs.nixlore.dev> <422046.patch.79303c7532e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422046#discussion_r2182465282
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -64,7 +64,7 @@ in
>  
>  [ ]
>  ++ optional (!atLeast12) ./fix-bug-80431.patch
> -++ optional (!lib.systems.equals targetPlatform hostPlatform) ./libstdc++-target.patch
> +++ optional (!lib.systems.equals targetPlatform hostPlatform && !atLeast15) ./libstdc++-target.patch

[nitpick] Consider extracting the combined condition into a named variable (e.g., `applyLibstdcxxPatch = !lib.systems.equals targetPlatform hostPlatform && !atLeast15`) for clarity and easier future modifications.
```suggestion
++ optional (applyLibstdcxxPatch) ./libstdc++-target.patch
```
