From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Tue, 21 Jan 2025 18:16:54 +0000
Message-ID: <368594.rc1924182510@nixpkgs.nixlore.dev>
In-Reply-To: <368594.patch.e1b59f78a99c@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.patch.e1b59f78a99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1924182510
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
> @@ -54,7 +55,12 @@ stdenvNoCC.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = {
> +      inherit (nixosTests) homer;

```suggestion
      inherit (nixosTests.homer) caddy nginx;
```
Otherwise tests won't evaluate (as they don't deep-seq). You can test this using e.g. `nix-build -A homer.tests`.
