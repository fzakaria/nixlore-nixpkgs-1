From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.14.0 -> 0.15.0
Date: Tue, 14 Jan 2025 14:03:55 +0000
Message-ID: <373582.rc1914868339@nixpkgs.nixlore.dev>
In-Reply-To: <373582.rc1914358375@nixpkgs.nixlore.dev>
References: <373582@nixpkgs.nixlore.dev> <373582.rc1914358375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373582#discussion_r1914868339
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
> @@ -121,7 +122,10 @@ rustPlatform.buildRustPackage rec {
>  
>    dontPatchELF = true;
>  
> -  passthru.tests.test = nixosTests.terminal-emulators.alacritty;
> +  passthru = {
> +    tests.test = nixosTests.terminal-emulators.alacritty;
> +    updateScript = nix-update-script { };

Hmm, interesting. I thought an update script was required for that. I need to check in more detail what the bot does then.
