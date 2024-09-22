From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: fix LDAP support
Date: Sun, 22 Sep 2024 13:40:47 +0000
Message-ID: <342130.rc1770558008@nixpkgs.nixlore.dev>
In-Reply-To: <342130.patch.a6a8bdf09c1e@nixpkgs.nixlore.dev>
References: <342130@nixpkgs.nixlore.dev> <342130.patch.a6a8bdf09c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342130#discussion_r1770558008
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -48,7 +51,7 @@ stdenv.mkDerivation rec {
>        "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
>        "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
>        "--with-modprobedir=${placeholder "out"}/etc/modprobe.d"
> -    ] ++ lib.optional enableLdap "--with-ldap";
> +    ] ++ lib.optional enableLdap "--enable-ldap";

http://git.linux-nfs.org/?p=steved/nfs-utils.git;a=blob;f=configure.ac;h=04e79c133d4c51f897d61b4390c8fe077be4eab3;hb=HEAD#l455
