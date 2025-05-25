From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Sun, 25 May 2025 14:30:57 +0000
Message-ID: <410531.rc2106219116@nixpkgs.nixlore.dev>
In-Reply-To: <410531@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#discussion_r2106219116
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
> @@ -80,7 +80,12 @@ stdenv.mkDerivation rec {
>  
>    passthru = {
>      updateScript = ./update.sh;
> -    tests.smoke-test = nixosTests.prowlarr;
> +    tests = {
> +      inherit (nixosTests)
> +        prowlarr
> +        prowlarr-custom-datadir

```suggestion
```

obsolete
