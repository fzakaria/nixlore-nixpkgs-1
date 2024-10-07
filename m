From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Mon, 07 Oct 2024 09:25:27 +0000
Message-ID: <337736.rc1789856182@nixpkgs.nixlore.dev>
In-Reply-To: <337736.rc1787675833@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.rc1787675833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1789856182
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -2,29 +2,42 @@
> [...]
> +    # nix store
> +    exec @out@/libexec/${pname} \
> +      --dbpath="$HOME/.cache/sysdig-cli-scanner/" "$@"
> +  '';
>  in
>  stdenv.mkDerivation {
> -  pname = "sysdig-cli-scanner";
> +  inherit pname;

If it's called `sysdig-cli-scanner-unwrapped`, then the unwrapped `sysdig-cli-scanner` won't be visible, since it's not exposed as a package, but copied into the final derivation.
For the record, this is the construct I followed: 

https://github.com/NixOS/nixpkgs/blob/e74612b0448ba9a726bbc1e98a99be6224ba4565/pkgs/games/fallout-ce/build.nix
