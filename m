From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Mon, 20 Apr 2026 10:29:42 +0000
Message-ID: <401753.rc3109970512@nixpkgs.nixlore.dev>
In-Reply-To: <401753.patch.1b9d9e1cfc37@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.patch.1b9d9e1cfc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3109970512
X-GitHub-Login: taylorhoward92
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

I've been building gz-cmake 5.1.0 on `aarch64-darwin` without issue (see #505237, which bumps this to 5.1.0). Can you share the specific error you're hitting? I'd rather fix it than block the platform as blocking darwin here cascades to every downstream gz-* package.
