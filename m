From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Thu, 22 Aug 2024 15:57:41 +0000
Message-ID: <335294.rc1727416236@nixpkgs.nixlore.dev>
In-Reply-To: <335294.rc1727412894@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev> <335294.rc1727412894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294#discussion_r1727416236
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

In fact, I'm now curious why we would have preferred `NIX_GIT_SSL_CAINFO` over `GIT_SSL_CAINFO` as well.
