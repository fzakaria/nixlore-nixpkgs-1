From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: simplify shell completion installation
Date: Fri, 06 Jun 2025 05:23:55 +0000
Message-ID: <414282.rc2131528365@nixpkgs.nixlore.dev>
In-Reply-To: <414282.patch.8e2aa7dae048@nixpkgs.nixlore.dev>
References: <414282@nixpkgs.nixlore.dev> <414282.patch.8e2aa7dae048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414282#discussion_r2131528365
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
> @@ -17,25 +17,23 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> -  useFetchCargoVendor = true;
>    cargoHash = "sha256-+BlLVnvI2qBfwEtyxmZFNhR9MEzs0/a1Ce6ALOKtoPU=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlaform) ''
```
https://github.com/NixOS/nixpkgs/issues/308283
