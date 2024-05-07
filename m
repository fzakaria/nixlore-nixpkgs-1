From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: build with correct passwd path
Date: Tue, 07 May 2024 21:48:34 +0000
Message-ID: <308325.rc1593144038@nixpkgs.nixlore.dev>
In-Reply-To: <308325.patch.54a3d44e24b8@nixpkgs.nixlore.dev>
References: <308325@nixpkgs.nixlore.dev> <308325.patch.54a3d44e24b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308325#discussion_r1593144038
X-GitHub-Login: SuperSandro2000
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

I always find it a bit cleaner to not use optionalAttrs for such things. We can probably place this inside of env and use optionalAttrs there. What do you think?
