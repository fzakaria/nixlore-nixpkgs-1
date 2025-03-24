From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyaa: init at 0.9.1
Date: Mon, 24 Mar 2025 22:47:46 +0000
Message-ID: <392566.c2749567200@nixpkgs.nixlore.dev>
In-Reply-To: <392566@nixpkgs.nixlore.dev>
References: <392566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392566#issuecomment-2749567200
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small updates to your package:
> 
> ```nix
> {
>   fetchFromGitHub,
>   lib,
>   nix-update-script,
>   rustPlatform,
>   versionCheckHook,
> }:
> 
> rustPlatform.buildRustPackage (finalAttrs: {
>   pname = "nyaa";
>   version = "0.9.1";
> 
>   src = fetchFromGitHub {
>     owner = "Beastwick18";
>     repo = "nyaa";
>     rev = "v${finalAttrs.version}";
>     hash = "sha256-WxOGtNMqQoEgztLaitwpE4MusGaLuKMmqi9L4prfOBY=";
>   };
> 
>   useFetchCargoVendor = true;
>   cargoHash = "sha256-oCe0Yn0DuwF7rG+MGBGQ0Fsgt3c4Wju7uFkp3+IiP0I=";
> 
>   doInstallCheck = true;
>   nativeInstallCheckInputs = [ versionCheckHook ];
>   versionCheckProgramArg = "--version";
> 
>   passthru.updateScript = nix-update-script { };
> 
>   meta = {
>     changelog = "https://github.com/Beastwick18/nyaa/releases/tag/v${finalAttrs.version}";
>     description = "A tui tool for browsing and downloading torrents";
>     homepage = "https://github.com/Beastwick18/nyaa";
>     license = lib.licenses.gpl3Only;
>     mainProgram = "nyaa";
>     maintainers = with lib.maintainers; [ redyf ];
>     platforms = lib.platform.unix;
>   };
> })
> ```
> 
> darwin.apple_sdk.frameworks is not needed since https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295 And then you can test the PR with: https://github.com/Defelo/nixpkgs-review-gha

Thank you very much! May I ask why is finalAttrs being used? I've seen it in a lot of packages lately but I didn't really understood the reason for it yet. Also thanks for sharing nixpkgs-review-gha, I had no idea about it :pray:
