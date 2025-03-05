From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Wed, 05 Mar 2025 08:37:49 +0000
Message-ID: <387173.rc1980935181@nixpkgs.nixlore.dev>
In-Reply-To: <387173.rc1980791749@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.rc1980791749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1980935181
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1108,165 +1110,205 @@ rec {
> [...]
>            TERM = "xterm-256color";
>          };
>  
> +      # https://github.com/NixOS/nix/blob/2.26.2/src/libstore/unix/build/local-derivation-goal.cc#L1783
> +      runChildEnv = {
> +        # https://github.com/NixOS/nix/blob/2.26.2/src/libstore/globals.hh#L1052-L1067
> +        NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +        SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

Going to take the same stance as dynamic linker path hardcoding and just view this as unsupported. OpenSSL supports `SSL_CERT_FILE` and there probably isn't good reason to hardcode any paths when bypassing OpenSSL.
