From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cht-sh: add fish shell support with completions
Date: Fri, 27 Dec 2024 14:03:44 +0000
Message-ID: <368406.rc1898529866@nixpkgs.nixlore.dev>
In-Reply-To: <368406.patch.07ade871ae19@nixpkgs.nixlore.dev>
References: <368406@nixpkgs.nixlore.dev> <368406.patch.07ade871ae19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368406#discussion_r1898529866
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
> @@ -30,9 +30,11 @@ stdenv.mkDerivation {
> [...]
>  
>      # install shell completion files
> -    mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions
> +    mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions $out/share/fish/{vendor_completions.d,vendor_functions.d}
>      mv share/bash_completion.txt $out/share/bash-completion/completions/cht.sh
>      cp share/zsh.txt $out/share/zsh/site-functions/_cht
> +    sed 's/function cheat.sh/function cht.sh/' share/fish.txt > $out/share/fish/vendor_functions.d/cht.sh.fish
> +    echo "complete -c cht.sh -xa '(curl -s cheat.sh/:list)'" > $out/share/fish/vendor_completions.d/cht.sh.fish

Is this something that can be contributed upstream?
