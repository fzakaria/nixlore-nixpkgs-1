From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixStatic: use git and man in installCheckInputs
Date: Wed, 21 Aug 2024 19:38:29 +0000
Message-ID: <336265.rc1725662388@nixpkgs.nixlore.dev>
In-Reply-To: <336265.rc1724669145@nixpkgs.nixlore.dev>
References: <336265@nixpkgs.nixlore.dev> <336265.rc1724669145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336265#discussion_r1725662388
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -246,6 +250,11 @@ self = stdenv.mkDerivation {
>    # See https://github.com/NixOS/nix/issues/5687
>    + lib.optionalString (atLeast25 && stdenv.isDarwin) ''
>      echo "exit 99" > tests/gc-non-blocking.sh
> +  '' + ''
> +    # For some reason when building nixStatic (some form of cross-compilation),
> +    # PATH doesn't get extended correctly by installCheckInputs

Indeed it does.
