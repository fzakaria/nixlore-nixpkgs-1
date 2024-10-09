From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.3.5 -> 2.4.0
Date: Wed, 09 Oct 2024 14:21:45 +0000
Message-ID: <335353.rc1793623392@nixpkgs.nixlore.dev>
In-Reply-To: <335353.patch.d17488699f04@nixpkgs.nixlore.dev>
References: <335353@nixpkgs.nixlore.dev> <335353.patch.d17488699f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335353#discussion_r1793623392
X-GitHub-Login: SuperSandro2000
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

the configureFlagsArray can be merged into configureFlags
