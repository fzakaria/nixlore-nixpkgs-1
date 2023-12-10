From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 10 Dec 2023 11:30:16 +0000
Message-ID: <271071.rc1421732795@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421732795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -233,7 +232,7 @@ in runCommandLocal name {
>      '';
>      inherit args fhsenv;
>    };
> -} ''
> +}) ''
>    mkdir -p $out/bin
>    ln -s ${bin} $out/bin/${pname}

Ultimately, this line is why we cannot get rid of `pname = args.pname or (lib.getName args.name)`. The fix is to decouple the binary name from the package name but that is way out of scope for this PR
