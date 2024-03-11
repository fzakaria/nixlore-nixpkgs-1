From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.96 -> 0.97
Date: Mon, 11 Mar 2024 19:08:27 +0000
Message-ID: <295048.rc1520293511@nixpkgs.nixlore.dev>
In-Reply-To: <295048.patch.4162c6799940@nixpkgs.nixlore.dev>
References: <295048@nixpkgs.nixlore.dev> <295048.patch.4162c6799940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295048#discussion_r1520293511
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -64,10 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    homepage = "https://gameoftrees.org";
> -    changelog = "https://gameoftrees.org/releases/CHANGES";
> -    license = licenses.isc;
> -    platforms = platforms.linux ++ platforms.darwin;
> -    maintainers = with maintainers; [ abbe afh ];
> +    maintainers = with lib.maintainers; [ abbe afh ];
> +    mainProgram = "got";
> +    platforms = with lib.platforms; [ darwin linux ];

platforms.darwin and platforms.linux are both lists, and meta.platforms expect a list of platforms, not a list of lists.
