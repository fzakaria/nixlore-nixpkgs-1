From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 8.20.1 -> 8.21.0
Date: Fri, 18 Oct 2024 19:00:08 +0000
Message-ID: <348923.rc1806913490@nixpkgs.nixlore.dev>
In-Reply-To: <348923.rc1803175876@nixpkgs.nixlore.dev>
References: <348923@nixpkgs.nixlore.dev> <348923.rc1803175876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348923#discussion_r1806913490
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitleaks/default.nix b/pkgs/tools/security/gitleaks/default.nix
> @@ -44,6 +45,8 @@ buildGoModule rec {
>      command = "${pname} version";
>    };
>  
> +  passthru.updateScript = nix-update-script { };

Manually updating gitleaks with `nix-update` adds the changelog and the diff to the commit message which also forms the content for the PR description. 

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages
> Package version upgrades usually allow for simpler commit messages, including attribute name, old and new version, as well as a reference to the relevant release notes/changelog.

`nix-shell maintainers/scripts/update.nix --argstr package gitleaks` doesn't do [this]. I highly doubt that people will start using `update.nix` over `nix-update` when updating packages manually, if not necessary, as you have to create the commit message by yourself.

The README (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) also says:

> While not strictly necessary if the project is listed on [Repology](https://repology.org/)...

`passthru.updateScript = nix-update-script { };` would then only be for convenience.
