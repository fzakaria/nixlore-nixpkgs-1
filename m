From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: add regex to avoid ryantm PRs for the `-man` releases
Date: Wed, 18 Jun 2025 17:46:53 +0000
Message-ID: <417551.rc2155176560@nixpkgs.nixlore.dev>
In-Reply-To: <417551.rc2152543498@nixpkgs.nixlore.dev>
References: <417551@nixpkgs.nixlore.dev> <417551.rc2152543498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417551#discussion_r2155176560
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -75,7 +75,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9])$"

Yeah, I don't have a strong opinion. You'd prefer me to change this? I found the more precise regex a bit nicer, but it's really not that important. As long as we stop getting those annoying bot PRs every week.
