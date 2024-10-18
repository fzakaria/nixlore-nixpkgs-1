From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: adding completions + removing redudant bin directory
Date: Fri, 18 Oct 2024 14:28:12 +0000
Message-ID: <348162.rc1806601310@nixpkgs.nixlore.dev>
In-Reply-To: <348162.patch.d90af1448cfa@nixpkgs.nixlore.dev>
References: <348162@nixpkgs.nixlore.dev> <348162.patch.d90af1448cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348162#discussion_r1806601310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-abbr/default.nix b/pkgs/shells/zsh/zsh-abbr/default.nix
> @@ -17,10 +17,15 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> -    install -D zsh-abbr.zsh $out/share/zsh/${pname}/abbr.plugin.zsh
> -    # Needed so that `man` can find the manpage, since it looks via PATH
> -    mkdir -p $out/bin
> +    runHook preInstall
> +
> +    install zsh-abbr.plugin.zsh zsh-abbr.zsh -Dt $out/share/zsh/${pname}/
> +    install completions/_abbr -Dt $out/share/zsh/${pname}/completions/

```suggestion
    install zsh-abbr.plugin.zsh zsh-abbr.zsh -Dt $out/share/zsh/zsh-abbr/
    install completions/_abbr -Dt $out/share/zsh/zsh-abbr/completions/
```
