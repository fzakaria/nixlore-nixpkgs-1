From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.timonwong.shellcheck: 0.26.3 -> 0.37.0
Date: Wed, 03 Apr 2024 19:53:30 +0000
Message-ID: <300948.rc1550361592@nixpkgs.nixlore.dev>
In-Reply-To: <300948.patch.07ec8b2b428c@nixpkgs.nixlore.dev>
References: <300948@nixpkgs.nixlore.dev> <300948.patch.07ec8b2b428c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300948#discussion_r1550361592
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4209,16 +4209,20 @@ let
> [...]
> +          sha256 = "1d0blynn6c2hz4y9fk7b5wsa3x168gxyycr5d05zqp0rx520m5wc";
>          };
>          nativeBuildInputs = [ jq moreutils ];
>          postInstall = ''
>            cd "$out/$installPrefix"
>            jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${shellcheck}/bin/shellcheck"' package.json | sponge package.json
>          '';
>          meta = {

Using `with` is bad practice. It creates problems in static analysis. This has been debated many times. The recommendation is to not use `with`. Particularly on `meta`. But for `meta.maintainers` is fine.
