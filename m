From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 8.20.1 -> 8.21.0
Date: Thu, 17 Oct 2024 16:59:31 +0000
Message-ID: <348923.rc1805120338@nixpkgs.nixlore.dev>
In-Reply-To: <348923.rc1803175876@nixpkgs.nixlore.dev>
References: <348923@nixpkgs.nixlore.dev> <348923.rc1803175876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348923#discussion_r1805120338
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitleaks/default.nix b/pkgs/tools/security/gitleaks/default.nix
> @@ -44,6 +45,8 @@ buildGoModule rec {
>      command = "${pname} version";
>    };
>  
> +  passthru.updateScript = nix-update-script { };

It let me run `nix-shell maintainers/scripts/update.nix --argstr package gitleaks` to generate this PR, which did not work before adding this.

This is the current advice in `pkgs/README.md`; if the situation has changed, please open a PR for that file: https://github.com/NixOS/nixpkgs/blob/7e9f7ce40331de889033e2e82b2e1cd96f7cdabe/pkgs/README.md#automatic-package-updates
