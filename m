From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: add shell completions
Date: Thu, 05 Dec 2024 19:12:24 +0000
Message-ID: <362157.rc1871950676@nixpkgs.nixlore.dev>
In-Reply-To: <362157.patch.a8fd645b0819@nixpkgs.nixlore.dev>
References: <362157@nixpkgs.nixlore.dev> <362157.patch.a8fd645b0819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362157#discussion_r1871950676
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -30,7 +31,10 @@ rustPlatform.buildRustPackage {
>  
>    cargoHash = "sha256-kb18phtY5rRNUw0ZaZu2tipAaOURSy+2duf/+cOj5Y8=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    installShellFiles

```suggestion
  ] ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
    installShellFiles
```
