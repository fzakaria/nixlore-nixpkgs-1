From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: build with correct passwd path
Date: Thu, 02 May 2024 13:27:11 +0000
Message-ID: <308325.rc1587636577@nixpkgs.nixlore.dev>
In-Reply-To: <308325.rc1587274846@nixpkgs.nixlore.dev>
References: <308325@nixpkgs.nixlore.dev> <308325.rc1587274846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308325#discussion_r1587636577
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -96,6 +96,10 @@ stdenv.mkDerivation {
>  
>    ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}= [ "-laudit" ] ++ lib.optionals withKerberos [ "-lkeyutils" ];
>  
> +  # openssh calls passwd to allow the user to reset an expired password, but nixos
> +  # doesn't ship it at /usr/bin/passwd.
> +  PATH_PASSWD_PROG = "/run/wrappers/bin/passwd";

Most straightforward way I can think of would be adding an overridable arg to the top of the file, e.g. `isNixOS ? stdenv.hostPlatform.isLinux`
