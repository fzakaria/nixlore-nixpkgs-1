From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest: add update script
Date: Wed, 22 May 2024 09:58:00 +0000
Message-ID: <313091.rc1609661908@nixpkgs.nixlore.dev>
In-Reply-To: <313091.rc1609619721@nixpkgs.nixlore.dev>
References: <313091@nixpkgs.nixlore.dev> <313091.rc1609619721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313091#discussion_r1609661908
X-GitHub-Login: jopejoe1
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

Yes, it does work with fetchFromGitHub, because the meta.homepage url for the src gets set to the repos base url which supports git interactions.
