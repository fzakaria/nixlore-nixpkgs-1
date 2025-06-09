From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Mon, 09 Jun 2025 08:24:07 +0000
Message-ID: <412169.rc2135277890@nixpkgs.nixlore.dev>
In-Reply-To: <412169.patch.8faa0d4cabd8@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev> <412169.patch.8faa0d4cabd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#discussion_r2135277890
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -45,18 +47,16 @@ rustPlatform.buildRustPackage rec {
>    nativeInstallCheckInputs = [
>      versionCheckHook
>    ];
> -  versionCheckProgram = "${placeholder "out"}/bin/hx";
> +  versionCheckProgram = placeholder "out" + "/bin/hx";

These lines are functionally equivalent - is there a particular reason for the change?
