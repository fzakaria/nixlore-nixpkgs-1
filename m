From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: adding completions + removing redudant bin directory
Date: Fri, 18 Oct 2024 14:29:32 +0000
Message-ID: <348162.rc1806604438@nixpkgs.nixlore.dev>
In-Reply-To: <348162.rc1806601585@nixpkgs.nixlore.dev>
References: <348162@nixpkgs.nixlore.dev> <348162.rc1806601585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348162#discussion_r1806604438
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-abbr/default.nix b/pkgs/shells/zsh/zsh-abbr/default.nix
> @@ -17,10 +17,15 @@ stdenv.mkDerivation rec {
> [...]
> -    mkdir -p $out/bin
> +    runHook preInstall
> +
> +    install zsh-abbr.plugin.zsh zsh-abbr.zsh -Dt $out/share/zsh/${pname}/
> +    install completions/_abbr -Dt $out/share/zsh/${pname}/completions/
> +
> +    # Required for `man` to find the manpage of abbr, since it looks via PATH
>      mv man $out/share/man

Because I wasn't the one that wrote that line and I was not aware of its existence. Going to replace it with that alternative now! Thanks :)
