From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka: 7.0.0 -> 8.0.0
Date: Fri, 11 Oct 2024 16:42:42 +0000
Message-ID: <347878.rc1797202781@nixpkgs.nixlore.dev>
In-Reply-To: <347878.rc1797094520@nixpkgs.nixlore.dev>
References: <347878@nixpkgs.nixlore.dev> <347878.rc1797094520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347878#discussion_r1797202781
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

Generalizing this a bit, check hooks are more limited than passthru test derivations.

Two examples from memory:
- live555 has a passthru test that just builds VLC. Building VLC during a check hook is too cumbersome.
- handbrake has a passthru tests that fetches and reencodes Big Buck Bunny movie. Again a too cumbersome thing to be done during a check hook.
