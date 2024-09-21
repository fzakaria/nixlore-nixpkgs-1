From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zstd: init at 0-unstable-2020-06-03
Date: Sat, 21 Sep 2024 12:49:19 +0000
Message-ID: <343489.rc1769551297@nixpkgs.nixlore.dev>
In-Reply-To: <343489@nixpkgs.nixlore.dev>
References: <343489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343489#discussion_r1769551297
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/zstd/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ pkgs.zstd ];
> +
> +  preBuild = ''
> +    $CC -shared -o zstd-core${libExt} zstd-core.c -lzstd
> +  '';
> +
> +  preInstall = ''
> +    outd=$out/share/emacs/site-lisp/elpa/zstd-20200603.0

Well, this package has seen no updates in four years. I believe we will not need to be afraid of this hard-coding in the foreseeable future (famous last words)...
