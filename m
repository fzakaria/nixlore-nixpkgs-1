From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.bash-language-server: Add shellcheck to bin path
Date: Tue, 06 Feb 2024 19:43:44 +0000
Message-ID: <285146.rc1480452758@nixpkgs.nixlore.dev>
In-Reply-To: <285146.patch.b10b9598278e@nixpkgs.nixlore.dev>
References: <285146@nixpkgs.nixlore.dev> <285146.patch.b10b9598278e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285146#discussion_r1480452758
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -40,6 +40,13 @@ final: prev: {
>      };
>    };
>  
> +  bash-language-server = prev.bash-language-server.override {
> +    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
> +    postInstall = ''
> +      wrapProgram "$out/bin/bash-language-server" --prefix PATH : ${lib.makeBinPath [ pkgs.shellcheck ]}

```suggestion
      wrapProgram "$out/bin/bash-language-server" \
        --prefix PATH : ${lib.makeBinPath [ pkgs.shellcheck ]}
```
looks nicer to me but that's just personal preference.
