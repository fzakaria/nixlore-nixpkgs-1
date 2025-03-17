From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 22:25:16 +0000
Message-ID: <390208.rc1999760340@nixpkgs.nixlore.dev>
In-Reply-To: <390208.rc1997870469@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev> <390208.rc1997870469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#discussion_r1999760340
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -149,21 +153,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/dolphin-emu-nogui";
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

Ok fair enoough, this makes sense.
I reverted it :)
