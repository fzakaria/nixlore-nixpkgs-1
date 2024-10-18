From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: adding completions + removing redudant bin directory
Date: Fri, 18 Oct 2024 14:28:19 +0000
Message-ID: <348162.rc1806601585@nixpkgs.nixlore.dev>
In-Reply-To: <348162.patch.d90af1448cfa@nixpkgs.nixlore.dev>
References: <348162@nixpkgs.nixlore.dev> <348162.patch.d90af1448cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348162#discussion_r1806601585
X-GitHub-Login: SuperSandro2000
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

Why not use installManPage?
