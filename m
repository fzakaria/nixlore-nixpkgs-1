From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: build with correct passwd path
Date: Fri, 17 May 2024 00:04:33 +0000
Message-ID: <308325.rc1604194716@nixpkgs.nixlore.dev>
In-Reply-To: <308325.rc1593144038@nixpkgs.nixlore.dev>
References: <308325@nixpkgs.nixlore.dev> <308325.rc1593144038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308325#discussion_r1604194716
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -182,4 +183,9 @@ stdenv.mkDerivation {
>      maintainers = (extraMeta.maintainers or []) ++ (with maintainers; [ eelco aneeshusa ]);
>      mainProgram = "ssh";
>    } // extraMeta;
> -}
> +} // lib.optionalAttrs isNixos {
> +  # openssh calls passwd to allow the user to reset an expired password, but nixos
> +  # doesn't ship it at /usr/bin/passwd.
> +  PATH_PASSWD_PROG = "/run/wrappers/bin/passwd";

Yeah, that's much nicer. Wasn't aware of `env`!
