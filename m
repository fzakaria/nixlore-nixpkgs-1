From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka: 7.0.0 -> 8.0.0
Date: Fri, 11 Oct 2024 15:13:43 +0000
Message-ID: <347878.rc1797100222@nixpkgs.nixlore.dev>
In-Reply-To: <347878.rc1797094520@nixpkgs.nixlore.dev>
References: <347878@nixpkgs.nixlore.dev> <347878.rc1797094520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347878#discussion_r1797100222
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -85,11 +91,14 @@ let
> [...]
> +      versionCheckHook
> +    ];
> +    versionCheckProgram = "${placeholder "out"}/bin/czkawka_cli";
> +    versionCheckProgramArg = [ "--version" ];
> +    doInstallCheck = true;
> +
>      passthru = {
> -      tests.version = testers.testVersion {

I have put it back.
Just for curiosity though, I don't see how this is not redundant.
I mean that to evaluate this derivation, the package has to have been built (i.e. `versionCheckHook` succeeds).

Hence, if I'm not mistaking, there is no knowledge/information difference between the state where `passthru.tests` is built and the one where it is not yet built. Am I missing something here ?
