From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmg2img: 1.6.7 -> 1.6.7-unstable-2020-12-27
Date: Thu, 05 Dec 2024 08:43:59 +0000
Message-ID: <348765.rc1870916816@nixpkgs.nixlore.dev>
In-Reply-To: <348765.rc1870038005@nixpkgs.nixlore.dev>
References: <348765@nixpkgs.nixlore.dev> <348765.rc1870038005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348765#discussion_r1870916816
X-GitHub-Login: KSJ2000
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

Yup, did `nix-shell maintainers/scripts/update.nix --argstr package dmg2img` and also tried with `passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };` instead of `unstableGitUpdater` and it was the same.
Both used the develop branch, it being the default.
