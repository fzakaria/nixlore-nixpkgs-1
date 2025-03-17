From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dolphin-emu[-primehack]: cleanup, move to by-name
Date: Mon, 17 Mar 2025 06:29:49 +0000
Message-ID: <390208.rc1998022607@nixpkgs.nixlore.dev>
In-Reply-To: <390208.rc1997870469@nixpkgs.nixlore.dev>
References: <390208@nixpkgs.nixlore.dev> <390208.rc1997870469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390208#discussion_r1998022607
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

I am not sure to see the link here.
Let's pretend someone builds `dolphin-emu` and then (hopefully) does not forget to build `dolphin-emu.tests` which ends up failing.
He will have to somehow fix something and rebuild the package anyway, right? Am I missing something.

My concern with `passthru.tests.version` is that it can be easily forgotten and/or ignored.
