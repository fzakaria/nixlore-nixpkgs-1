From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digiham: 0.6.0 -> 0.6.2, fix build
Date: Sun, 02 Mar 2025 20:35:07 +0000
Message-ID: <384311.rc1976710338@nixpkgs.nixlore.dev>
In-Reply-To: <384311.rc1971101258@nixpkgs.nixlore.dev>
References: <384311@nixpkgs.nixlore.dev> <384311.rc1971101258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384311#discussion_r1976710338
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digiham/package.nix b/pkgs/by-name/di/digiham/package.nix
> @@ -31,11 +37,15 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${builtins.placeholder "out"}/bin/dmr_decoder";
> +  doInstallCheck = true;
> +
> +  meta = {
>      homepage = "https://github.com/jketterl/digiham";
>      description = "tools for decoding digital ham communication";

Fixed, thanks
