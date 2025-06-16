From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: 250321-57590c48b -> 250426-27ec7a128
Date: Mon, 16 Jun 2025 15:04:39 +0000
Message-ID: <404478.rc2150247344@nixpkgs.nixlore.dev>
In-Reply-To: <404478.rc2111700542@nixpkgs.nixlore.dev>
References: <404478@nixpkgs.nixlore.dev> <404478.rc2111700542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404478#discussion_r2150247344
X-GitHub-Login: ajs124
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

I disagree. As a user of this package, I will always prefer the package building over this feature working.

Thanks for reminding me why I don't want to contribute to nixpkgs anymore, though.
It's people like you.
