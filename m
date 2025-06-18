From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: add regex to avoid ryantm PRs for the `-man` releases
Date: Wed, 18 Jun 2025 17:51:39 +0000
Message-ID: <417551.rc2155183865@nixpkgs.nixlore.dev>
In-Reply-To: <417551.rc2152543498@nixpkgs.nixlore.dev>
References: <417551@nixpkgs.nixlore.dev> <417551.rc2152543498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417551#discussion_r2155183865
X-GitHub-Login: GrimmTheShrimp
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

Eh, either works. I just wanted to make sure you knew about the simple version, but i will not block on this. Splitting the lines instead of `=` seems common, but i also don't see any doc about that, and no doc = no block. Restricting the update script seems fine, if you have a look and make sure it works in the future, then you can probably merge as-is.
