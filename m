From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:39:11 +0000
Message-ID: <418218.rc2159434926@nixpkgs.nixlore.dev>
In-Reply-To: <418218.rc2159406309@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.rc2159406309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159434926
X-GitHub-Login: dotlambda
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

distutils is what node-gyp actually uses and setuptools just happens to include it
