From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: add update script
Date: Wed, 22 May 2024 09:28:37 +0000
Message-ID: <313091.rc1609619721@nixpkgs.nixlore.dev>
In-Reply-To: <313091.patch.3907a5667373@nixpkgs.nixlore.dev>
References: <313091@nixpkgs.nixlore.dev> <313091.patch.3907a5667373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313091#discussion_r1609619721
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -128,6 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
>      mv $out/minetest.app $out/Applications
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    ignoredVersions = "^[^.]+$|.*-android$";
> +  };

Does this actually work with fetchFromGitHub? I think it needs an `url` parameter
