From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: 250321-57590c48b -> 250426-27ec7a128
Date: Mon, 16 Jun 2025 15:45:28 +0000
Message-ID: <404478.rc2150330311@nixpkgs.nixlore.dev>
In-Reply-To: <404478.rc2111700542@nixpkgs.nixlore.dev>
References: <404478@nixpkgs.nixlore.dev> <404478.rc2111700542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404478#discussion_r2150330311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/backend.nix b/pkgs/by-name/ph/photoprism/backend.nix
> @@ -30,18 +40,17 @@ buildGoModule rec {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace internal/commands/passwd.go --replace '/bin/stty' "${coreutils}/bin/stty"
> +    substituteInPlace internal/commands/passwd.go --replace-warn '/bin/stty' "${coreutils}/bin/stty"

`--replace-warn` is supposed to be used for places where you cannot determine the files within reason that are supposed to be replaced. For example if you discovering files with find or replace on all files within a broad range of directories. If you can determine the exact file list very easily and without listing way to many files, than `--replace-error` should always be used. Lets assume this changes within one of the next updates and it doesn't cause a test/build failure then the feature would just break if no one checked the build logs for the warning (that's how it is usually done). We would then put the breakage onto someone updating the package in good fait and someone else reviewing it and I wouldn't expect necessarily that they absolutely notice that and I would like to prevent that, especially if it is that easy.

So that's neither about you or me but about other people touching the package in the future and helping them to prevent mistakes that are easily preventable.
