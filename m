From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.3.5 -> 2.4.0
Date: Thu, 10 Oct 2024 20:04:11 +0000
Message-ID: <335353.rc1796029977@nixpkgs.nixlore.dev>
In-Reply-To: <335353.rc1793623392@nixpkgs.nixlore.dev>
References: <335353@nixpkgs.nixlore.dev> <335353.rc1793623392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335353#discussion_r1796029977
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
> @@ -76,9 +60,6 @@ stdenv.mkDerivation rec {
>    # --with-ping-command needs to be done here instead of in
>    # configureFlags due to the spaces in the argument
>    postPatch = ''
> -    substituteInPlace po/Makefile.in.in \
> -      --replace /bin/sh ${runtimeShell}
> -
>      sed -i configure.ac \
>        -e 's|^DEFAULT_PATH=.*|DEFAULT_PATH=\"${binPath}\"|'

As the comment says, this does not work due to the spaces.

https://github.com/NixOS/nixpkgs/blob/d17488699f04a0a04ee4402ff22275c384508a9e/pkgs/servers/monitoring/plugins/default.nix#L60-L61

I have just verified this. The comment is still correct.
