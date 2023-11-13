From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: add shell completions
Date: Mon, 13 Nov 2023 00:48:15 +0000
Message-ID: <267061.rc1390525451@nixpkgs.nixlore.dev>
In-Reply-To: <267061.patch.bfa27b35065f@nixpkgs.nixlore.dev>
References: <267061@nixpkgs.nixlore.dev> <267061.patch.bfa27b35065f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267061#discussion_r1390525451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
> @@ -13,8 +13,18 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-D0XhrweO0A1+81Je4JZ0lmnbIHstNvefpmogCyB4FEE=";
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
>  
> +  postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
other packages are just using this because an emulator can be quite a heavy lifter to just generate some script files.
