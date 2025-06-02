From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] treewide: passthru outputBin as `bin`
Date: Mon, 02 Jun 2025 14:19:29 +0000
Message-ID: <410952.rc2121296593@nixpkgs.nixlore.dev>
In-Reply-To: <410952.patch.c7337f60482c@nixpkgs.nixlore.dev>
References: <410952@nixpkgs.nixlore.dev> <410952.patch.c7337f60482c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410952#discussion_r2121296593
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhandy/0.x.nix b/pkgs/development/libraries/libhandy/0.x.nix
> @@ -28,12 +28,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "source.puri.sm";
>      owner = "Librem5";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "libhandy";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
