From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Thu, 08 Feb 2024 17:56:24 +0000
Message-ID: <271161.rc1483380986@nixpkgs.nixlore.dev>
In-Reply-To: <271161.patch.7c830f58361c@nixpkgs.nixlore.dev>
References: <271161@nixpkgs.nixlore.dev> <271161.patch.7c830f58361c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271161#discussion_r1483380986
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -17,9 +17,9 @@ branchName=$NIX_PREFETCH_GIT_BRANCH_NAME
>  out=${out:-}
>  http_proxy=${http_proxy:-}
>  
> -# allow overwriting cacert's ca-bundle.crt with a custom one
> -# this can be done by setting NIX_GIT_SSL_CAINFO and NIX_SSL_CERT_FILE environment variables for the nix-daemon
> -GIT_SSL_CAINFO=${NIX_GIT_SSL_CAINFO:-$GIT_SSL_CAINFO}
> +# NOTE: use of NIX_GIT_SSL_CAINFO is for backwards compatibility; NIX_SSL_CERT_FILE is preferred
> +# as of PR#TODO

Can be done now.
