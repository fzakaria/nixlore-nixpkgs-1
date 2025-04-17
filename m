From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo-lts: 7.0.14 -> 11.0.0, forgejo: 10.0.3 -> 11.0.0
Date: Thu, 17 Apr 2025 13:13:29 +0000
Message-ID: <399322.rc2048916827@nixpkgs.nixlore.dev>
In-Reply-To: <399322.rc2048874504@nixpkgs.nixlore.dev>
References: <399322@nixpkgs.nixlore.dev> <399322.rc2048874504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399322#discussion_r2048916827
X-GitHub-Login: emilylange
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

Upstream still uses `gitea` as binary name, as per https://codeberg.org/forgejo/forgejo/src/commit/9ebdc0993980ceddda103fa2e6dd82f18cd52f77/Makefile#L63

In my out-of-tree variant I nonetheless opted to use `forgejo` as well and have `gitea` as a symlink.
But I wouldn't do the same in nixpkgs just yet.

But I don't think we would want `forgejo.org` as binary name either way, because this is not what the upstream docs reference and really just an implementation detail of our `go/module.nix` in nixpkgs, if that makes sense
