From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 16:40:13 +0000
Message-ID: <270095.rc1405431638@nixpkgs.nixlore.dev>
In-Reply-To: <270095.rc1405385180@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.rc1405385180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405431638
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
> @@ -83,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # the following error:
>      # E: Unable to determine a suitable packaging system type
>      ln -s ${lib.getBin dpkg}/bin/dpkg $out/bin/dpkg
> +
> +    # apt-key is a shell script, as such, we need to specify its dependencies,
> +    # since $PATH could be controlled by other packages
> +    patsh -f $out/bin/apt-key -s ${builtins.storeDir}

I want to clarify that `patchShebangs` does fix `apt-key` when called from an interactive session. The issue I was getting is when `mmdebstrap` calls `apt-get`, which in turn calls `apt-key`. In that case the `PATH` is the one I `makeWrapper` specifically for `mmdebstrap`, and caused `apt-key` to fail.
