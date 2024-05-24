From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: Fixes missing man pages
Date: Fri, 24 May 2024 07:07:16 +0000
Message-ID: <313045.rc1612961342@nixpkgs.nixlore.dev>
In-Reply-To: <313045.patch.651e55cbe0d0@nixpkgs.nixlore.dev>
References: <313045@nixpkgs.nixlore.dev> <313045.patch.651e55cbe0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313045#discussion_r1612961342
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zinit/default.nix b/pkgs/shells/zsh/zinit/default.nix
> @@ -24,6 +24,9 @@ stdenvNoCC.mkDerivation rec {
>      install -m0644 zinit{,-side,-install,-autoload}.zsh "$outdir"
>      install -m0755 share/git-process-output.zsh "$outdir"
>  
> +    mkdir "$outdir/doc"
> +    install -m0644 doc/zinit.1 "$outdir/doc/zinit.1"

Use `installManpage` in `installShellFiles` (add it to `nativeBuildInputs`).

```suggestion
    installManpage doc/zinit.1
```
