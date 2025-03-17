From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 03:09:59 +0000
Message-ID: <390208.rc1997870469@nixpkgs.nixlore.dev>
In-Reply-To: <390208.patch.34034b75f1a9@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev> <390208.patch.34034b75f1a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#discussion_r1997870469
X-GitHub-Login: pbsds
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

This build is 30+ minutes on a powerful builder, please revert to `testers.testVersion`
