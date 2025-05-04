From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 18:59:00 +0000
Message-ID: <403862.rc2072685452@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072679426@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072679426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072685452
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    (lib.cmakeBool "BUILD_TESTS" buildTests)
> +    (lib.cmakeBool "BUILD_ALL" buildAll)
> +  ];
> +
> +  # static and shared are both required for tests building.
> +  doCheck = withStatic && withShared;
> +
> +  meta = with lib; {

> Let's move the `with lib;` around single expression

Done.
