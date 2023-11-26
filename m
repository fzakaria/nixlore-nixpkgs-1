From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 11:56:50 +0000
Message-ID: <270095.rc1405385180@nixpkgs.nixlore.dev>
In-Reply-To: <270095.patch.ddb53ac82faf@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.patch.ddb53ac82faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405385180
X-GitHub-Login: RaitoBezarius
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

I highly recommend putting as a parameter `nixStoreDir ? config.nix.storeDir or builtins.storeDir` (grep for storeDir to see how we do it in other packages or top-level).
