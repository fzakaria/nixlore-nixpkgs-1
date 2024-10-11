From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka: 7.0.0 -> 8.0.0
Date: Fri, 11 Oct 2024 15:08:55 +0000
Message-ID: <347878.rc1797094520@nixpkgs.nixlore.dev>
In-Reply-To: <347878.patch.68dfd7a17498@nixpkgs.nixlore.dev>
References: <347878@nixpkgs.nixlore.dev> <347878.patch.68dfd7a17498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347878#discussion_r1797094520
X-GitHub-Login: AndersonTorres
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

Do not remove the passthru test.

INB4: this is not redundant, since the passthru test runs as a derivation, while the check hook runs as a phase.
