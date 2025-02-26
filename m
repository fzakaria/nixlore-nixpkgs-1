From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Wed, 26 Feb 2025 22:19:39 +0000
Message-ID: <384099.rc1972502192@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#discussion_r1972502192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
> @@ -82,7 +82,7 @@ rustPlatform.buildRustPackage rec {
>      GEN_ARTIFACTS = "artifacts";
>      # FIXME: our libgit2 is currently too new
>      # LIBGIT2_NO_VENDOR = 1;
> -    NIX = lib.getExe nix;
> +    NIX = lib.getExe nixForLinking;

When looking at https://github.com/search?q=repo%3Anix-community%2Fnix-init+NIX+language%3ARust&type=code I don't think that is actually compiled in and if the env is not provided it just tried tries to execute "nix". Maybe we should move that to preCheck or so to make it clear.
