From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 13:35:14 +0000
Message-ID: <393260.rc2016605064@nixpkgs.nixlore.dev>
In-Reply-To: <393260.rc2016510586@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev> <393260.rc2016510586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#discussion_r2016605064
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

I included the version check in the first commit of this PR, so version mismatches shouldn't be the root of the issue.

If I run the command `nixpkgs-review pr 393260` with the latest commits, a part of the log is:
```text
error: builder for '/nix/store/caknjj03bzj8f0r39l3dcwkjiv2qk1pr-copilot-language-server-1.292.0.drv' failed with exit code 2;
       last 20 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fh98x45glggahmrcq8fp64v026xd41h2-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0
       > shrinking /nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0/bin/copilot-language-server
       > checking for references to /build/ in /nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0...
       > patching script interpreter paths in /nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 1.292.0 in the output of the command /nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0/bin/copilot-language-server --version
       > env: '{{storeDir}}/bin/copilot-language-server': No such file or directory
```
which is similar to my local build test.

I followed [helix](https://github.com/NixOS/nixpkgs/blob/698214a32beb4f4c8e3942372c694f40848b360d/pkgs/by-name/he/helix/package.nix) and added the appropriate `versionCheckProgram` and `versionCheckProgramArg` attributes.

A part of the logs says: `Did not find version 1.292.0 in the output of the command /nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0/bin/copilot-language-server --version`, but if I run the command locally in the terminal, i.e., `/nix/store/7cxn4xzfd6msbq5wykhqligg6fk6k62a-copilot-language-server-1.292.0/bin/copilot-language-server --version` I get the expected output `1.292.0`.
