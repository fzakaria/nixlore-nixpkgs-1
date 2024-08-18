From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.tsc: refactor
Date: Sun, 18 Aug 2024 18:25:20 +0000
Message-ID: <335438.rc1721034303@nixpkgs.nixlore.dev>
In-Reply-To: <335438.patch.f7fbcb8427f1@nixpkgs.nixlore.dev>
References: <335438@nixpkgs.nixlore.dev> <335438.patch.f7fbcb8427f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335438#discussion_r1721034303
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
> @@ -1,70 +1,50 @@
> [...]
>  
> -in symlinkJoin {
> -  name = "tsc-${version}";
> -  paths = [ tsc tsc-dyn ];
> +  ignoreCompilationError = false;
>  
>    passthru = {
> -    updateScript = let

No existing update scripts work for a rust package using `cargoLock.lockFile`, right?
