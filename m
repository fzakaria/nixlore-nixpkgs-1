From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Sun, 18 May 2025 09:25:14 +0000
Message-ID: <386768.rc2094455285@nixpkgs.nixlore.dev>
In-Reply-To: <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r2094455285
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -110,16 +98,42 @@ rustPlatform.buildRustPackage rec {
>    doInstallCheck = true;
>    versionCheckProgramArg = "-V";
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/binwalk --suffix PATH : ${
> +      lib.makeBinPath [

Better to put this list outside (like `runtimeDeps`) and reference with `finalAttrs` so it can be overrriden easily.
