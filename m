From: "renpenguin" <renpenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Tue, 04 Feb 2025 16:56:14 +0000
Message-ID: <365657.c2634546216@nixpkgs.nixlore.dev>
In-Reply-To: <365657@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#issuecomment-2634546216
X-GitHub-Login: renpenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have successfully build and tested the package on `x86_64-linux`.
> 
> Suggestion:
> 
> ```diff
> diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
> index 0d21771f5a86..c1e72086deaf 100644
> --- a/pkgs/by-name/di/display3d/package.nix
> +++ b/pkgs/by-name/di/display3d/package.nix
> @@ -2,6 +2,8 @@
>    lib,
>    rustPlatform,
>    fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> @@ -18,6 +20,12 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-E4Ncg9OPlYGra794pPS9u9oyqep+k3Ser5ZxfV+uSRM=";
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "CLI for rendering and animating 3D objects";
>      homepage = "https://github.com/renpenguin/display3d";
> ```

done! should be ready for merge now
