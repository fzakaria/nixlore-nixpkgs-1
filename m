From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 13:15:14 +0000
Message-ID: <393260.rc2016558484@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2016510586@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2016510586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2016558484
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -36,18 +52,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> -  npmDepsHash = "sha256-PLX/mN7xu8gMh2BkkyTncP3+rJ3nBmX+pHxl0ONXbe4=";
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +

Sorry about that. I read `nativeInstallInputs` instead of `nativeInstallCheckInputs` and put directly bellow `src`. I checked against other packages, like [helix](https://github.com/NixOS/nixpkgs/blob/698214a32beb4f4c8e3942372c694f40848b360d/pkgs/by-name/he/helix/package.nix), and added `doInstallCheck = true;` to trigger the check. Somehow it fails on my system, when I try to build it from my flake config:
```text
../flake ❯ nix build .#copilot-language-server -L                                                                                                                                                                      on  main [$!]
copilot-language-server> Using versionCheckHook
copilot-language-server> Running phase: unpackPhase
copilot-language-server> unpacking source archive /nix/store/rc47i4wb1b3aiydncjy4nqsq1nyklg65-source
copilot-language-server> source root is source
copilot-language-server> Running phase: patchPhase
copilot-language-server> Running phase: updateAutotoolsGnuConfigScriptsPhase
copilot-language-server> Running phase: configurePhase
copilot-language-server> no configure script, doing nothing
copilot-language-server> Running phase: buildPhase
copilot-language-server> no Makefile or custom buildPhase, doing nothing
copilot-language-server> Running phase: installPhase
copilot-language-server> Running phase: fixupPhase
copilot-language-server> shrinking RPATHs of ELF executables and libraries in /nix/store/5z5b474gfm4b8k2gax8jgmg063lb7yf8-copilot-language-server-1.290.0
copilot-language-server> shrinking /nix/store/5z5b474gfm4b8k2gax8jgmg063lb7yf8-copilot-language-server-1.290.0/bin/copilot-language-server
copilot-language-server> checking for references to /build/ in /nix/store/5z5b474gfm4b8k2gax8jgmg063lb7yf8-copilot-language-server-1.290.0...
copilot-language-server> patching script interpreter paths in /nix/store/5z5b474gfm4b8k2gax8jgmg063lb7yf8-copilot-language-server-1.290.0
copilot-language-server> Running phase: installCheckPhase
copilot-language-server> Executing versionCheckPhase
copilot-language-server> Did not find version 1.290.0 in the output of the command /nix/store/5z5b474gfm4b8k2gax8jgmg063lb7yf8-copilot-language-server-1.290.0/bin/copilot-language-server --version
copilot-language-server> env: '{{storeDir}}/bin/copilot-language-server': No such file or directory
```
but if I run `/nix/store/5z5b474gfm4b8k2gax8jgmg063lb7yf8-copilot-language-server-1.290.0/bin/copilot-language-server --version` I get the correct output...
