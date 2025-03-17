From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: 1.1.0 -> 1.1.2; modernize derivation
Date: Mon, 17 Mar 2025 07:39:30 +0000
Message-ID: <390269.rc1998108690@nixpkgs.nixlore.dev>
In-Reply-To: <390269.rc1997741124@nixpkgs.nixlore.dev>
References: <390269@nixpkgs.nixlore.dev> <390269.rc1997741124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390269#discussion_r1998108690
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -42,39 +44,44 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> +  checkFlags = [ "--skip=core::config::tests::test_load_configuration_file" ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/uad-ng";
> +  versionCheckProgramArg = "--version";

I see; sad
