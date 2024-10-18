From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: adding completions + removing redudant bin directory
Date: Fri, 18 Oct 2024 12:25:37 +0000
Message-ID: <348162.rc1806409507@nixpkgs.nixlore.dev>
In-Reply-To: <348162.rc1806257744@nixpkgs.nixlore.dev>
References: <348162@nixpkgs.nixlore.dev> <348162.rc1806257744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348162#discussion_r1806409507
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-abbr/default.nix b/pkgs/shells/zsh/zsh-abbr/default.nix
> @@ -17,9 +17,11 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
> -    install -D zsh-abbr.zsh $out/share/zsh/${pname}/abbr.plugin.zsh
> -    # Needed so that `man` can find the manpage, since it looks via PATH
> -    mkdir -p $out/bin
> +    install -D zsh-abbr.plugin.zsh $out/share/zsh/${pname}/zsh-abbr.plugin.zsh
> +    install -D zsh-abbr.zsh        $out/share/zsh/${pname}/zsh-abbr.zsh
> +    install -D completions/_abbr   $out/share/zsh/${pname}/completions/_abbr

This does not work since `fpath+=${0:A:h}/completions` (`zsh-abbr.plugin.zsh`) will not work and a patching has to be done. I'll modify it a little and commit instead. Thanks for suggestion!
