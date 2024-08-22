From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Thu, 22 Aug 2024 21:22:25 +0000
Message-ID: <335294.rc1727859223@nixpkgs.nixlore.dev>
In-Reply-To: <335294.rc1727412894@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev> <335294.rc1727412894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294#discussion_r1727859223
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -19,7 +19,7 @@ http_proxy=${http_proxy:-}
>  
>  # allow overwriting cacert's ca-bundle.crt with a custom one
>  # this can be done by setting NIX_GIT_SSL_CAINFO and NIX_SSL_CERT_FILE environment variables for the nix-daemon
> -GIT_SSL_CAINFO=${NIX_GIT_SSL_CAINFO:-$GIT_SSL_CAINFO}
> +GIT_SSL_CAINFO=${NIX_GIT_SSL_CAINFO:-${NIX_SSL_CERT_FILE:-$GIT_SSL_CAINFO}}

I'm starting to think this entire line should be moved out of `nix-prefetch-git` and into some sort of wrapper that only gets called by the Nix derivation. The problem is that `nix-prefetch-git`'s double-identity has been regularly forgotten and there's not a clear separation of "build-time" and "run-time" setup. If we clearly separate them, it may be easier to prevent this mistake into the future. The downside, of course, is that anything we do to this script has potential to break existing users/usage. There's probably little we can do to prevent that.
