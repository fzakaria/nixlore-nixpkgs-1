From: "kjhoerr" <kjhoerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.bash-language-server: Add shellcheck to bin path
Date: Wed, 07 Feb 2024 18:42:54 +0000
Message-ID: <285146.rc1481929723@nixpkgs.nixlore.dev>
In-Reply-To: <285146.rc1480452758@nixpkgs.nixlore.dev>
References: <285146@nixpkgs.nixlore.dev> <285146.rc1480452758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285146#discussion_r1481929723
X-GitHub-Login: kjhoerr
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

Yeah I agree on the formatting! I rebased and force pushed so that it's under the same commit. Thanks
