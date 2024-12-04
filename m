From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmg2img: 1.6.7 -> 1.6.7-unstable-2020-12-27
Date: Wed, 04 Dec 2024 18:02:55 +0000
Message-ID: <348765.rc1870038005@nixpkgs.nixlore.dev>
In-Reply-To: <348765.patch.197e68c0d34a@nixpkgs.nixlore.dev>
References: <348765@nixpkgs.nixlore.dev> <348765.patch.197e68c0d34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348765#discussion_r1870038005
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmg2img/package.nix b/pkgs/by-name/dm/dmg2img/package.nix
> @@ -1,33 +1,50 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 dmg2img vfdecrypt -t $out/bin
> +
> +    runHook postInstall
>    '';
>  
> +  passthru.updateScript = unstableGitUpdater { };

Are you sure this updater will check the develop branch?
