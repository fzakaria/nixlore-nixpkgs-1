From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka: 7.0.0 -> 8.0.0
Date: Fri, 11 Oct 2024 16:36:55 +0000
Message-ID: <347878.rc1797196921@nixpkgs.nixlore.dev>
In-Reply-To: <347878.rc1797094520@nixpkgs.nixlore.dev>
References: <347878@nixpkgs.nixlore.dev> <347878.rc1797094520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347878#discussion_r1797196921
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

The environment set during the check hook is not necessarily identical to the environment set during the passthru check.

This can be clearly seen by the line `versionCheckProgram = "${placeholder "out"}/bin/czkawka_cli";` you added above - further reinforced by the documentation:

> Using `$out` in the value of this variable won't work, as environment variables from this variable are not expanded by the hook. Hence using `placeholder` is unavoidable.

This is an issue that does not happen at all with the passthru check.

Therefore passthru checks are not the exact same thing as hook checks.
