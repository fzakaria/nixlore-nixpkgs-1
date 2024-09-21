From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zstd: init at 0-unstable-2020-06-03
Date: Sat, 21 Sep 2024 23:39:20 +0000
Message-ID: <343489.rc1769673119@nixpkgs.nixlore.dev>
In-Reply-To: <343489@nixpkgs.nixlore.dev>
References: <343489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343489#discussion_r1769673119
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preBuild = ''
> +    $CC -shared -o zstd-core${libExt} zstd-core.c -lzstd
> +  '';
> +
> +  preInstall = ''
> +    outd=$out/share/emacs/site-lisp/elpa/zstd-20200603.0
> +    install -Dm755 -t $outd zstd-core${libExt}
> +  '';

`zstd-20200603.0` can be referred to as `$ename-$melpaVersion` in bash.  However, I think it is better to add .so to the recipe.
```suggestion
  files = ''(:defaults "zstd-core${libExt}")'';
```
