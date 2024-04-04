From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.timonwong.shellcheck: 0.26.3 -> 0.37.0
Date: Thu, 04 Apr 2024 06:45:24 +0000
Message-ID: <300948.rc1551019136@nixpkgs.nixlore.dev>
In-Reply-To: <300948.rc1550361592@nixpkgs.nixlore.dev>
References: <300948@nixpkgs.nixlore.dev> <300948.rc1550361592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300948#discussion_r1551019136
X-GitHub-Login: msanft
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

Not sure about whether this is "lots of code". While I do agree about the nested `with` making the namespace unclear, can you link me any discussion where consent has been reached or an official statement on whether we want to avoid `with lib; meta`? I see that in your [tracking issue](https://github.com/NixOS/nixpkgs/issues/208242), you refer to the [nix.dev article](https://nix.dev/guides/best-practices.html), which (afais) only talks about top-level `with`s, which this is not, right?
