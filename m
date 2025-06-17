From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: add regex to avoid ryantm PRs for the `-man` releases
Date: Tue, 17 Jun 2025 15:16:54 +0000
Message-ID: <417551.rc2152543498@nixpkgs.nixlore.dev>
In-Reply-To: <417551.patch.ac55f4a31aa8@nixpkgs.nixlore.dev>
References: <417551@nixpkgs.nixlore.dev> <417551.patch.ac55f4a31aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417551#discussion_r2152543498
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

What most people do is the following:
```suggestion
        "--version-regex"
        "^v([0-9.]+)$"
```
Of course there is nothing wrong with forcing more specific 3-number semver.
