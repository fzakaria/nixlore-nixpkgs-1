From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Wed, 06 May 2026 19:31:56 +0000
Message-ID: <401753.rc3196951116@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc3109970512@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc3109970512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3196951116
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -21,41 +22,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "CMake modules to build Gazebo projects";
>      homepage = "https://github.com/gazebosim/gz-cmake";
>      changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;
>      maintainers = with lib.maintainers; [ guelakais ];
> +    badPlatforms = lib.platforms.darwin; # hard replicable building error

The problem is that I can’t reproduce this error because it doesn’t happen to me either. However, others have encountered this error. As I couldn’t reproduce the error and didn’t want to get bogged down in pointless discussions, I simply gave up on this. To be fair, I’m still learning about `nix` and `nixpkgs`. That’s why not everything I do works perfectly.
