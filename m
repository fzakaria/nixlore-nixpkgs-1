From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo-lts: 7.0.14 -> 11.0.0, forgejo: 10.0.3 -> 11.0.0
Date: Thu, 17 Apr 2025 12:50:48 +0000
Message-ID: <399322.rc2048874504@nixpkgs.nixlore.dev>
In-Reply-To: <399322.patch.bc1b7b43e06b@nixpkgs.nixlore.dev>
References: <399322@nixpkgs.nixlore.dev> <399322.patch.bc1b7b43e06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399322#discussion_r2048874504
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -128,6 +128,10 @@ buildGoModule rec {
>      in
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
> +  preInstall = ''
> +    mv "$GOPATH/bin/forgejo.org" "$GOPATH/bin/gitea"

Any reason not to symlink gitea->forgejo.org? It would be nice to move away from gitea things in this package eventually.
