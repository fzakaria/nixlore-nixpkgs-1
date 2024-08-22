From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Thu, 22 Aug 2024 16:06:05 +0000
Message-ID: <335294.rc1727430010@nixpkgs.nixlore.dev>
In-Reply-To: <335294.rc1727412894@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev> <335294.rc1727412894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294#discussion_r1727430010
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

I believe the confusion comes about because `fetchgit`'s `nix-prefetch-git` script runs in *two* different contexts:

It runs in Nix builds as a FO derivation. Here, `GIT_SSL_CAINFO` is a constant and designed to be a last fallback if none of the `impureEnvVars` versions override it.

However, it *also* runs as a standalone script for prefetching. In *this* context, `GIT_SSL_CAINFO` is *not* usually set. If it *is* set, it almost certainly isn't being set in a way where it's expected to be the fallback if two other environment variables are not set.

I'm not sure if there's an obvious way to clear up this confusion. One way would be to bake in the default with a substitution so that it doesn't mess with expectations and make `GIT_SSL_CAINFO` only fallback to another value if it's not set.
