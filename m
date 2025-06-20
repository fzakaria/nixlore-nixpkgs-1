From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:15:41 +0000
Message-ID: <418218.rc2159406309@nixpkgs.nixlore.dev>
In-Reply-To: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159406309
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -9,47 +9,43 @@
> [...]
>  
>    nativeBuildInputs = [
>      yarn-berry
> -    nodejs_22
> +    nodejs
>      yarn-berry.yarnBerryConfigHook
> -    (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
> +    (python3.withPackages (ps: [ ps.distutils ])) # Used by node-gyp

Isn't distutils deprecated and supposed to be superseded by setuptools?
At least [python docs](https://docs.python.org/3.10/library/distutils.html) states so. Not very knowledgeable about python packaging but sounds better to use the new tool.
