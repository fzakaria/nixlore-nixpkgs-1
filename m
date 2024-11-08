From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Fri, 08 Nov 2024 08:54:07 +0000
Message-ID: <354253.rc1833957243@nixpkgs.nixlore.dev>
In-Reply-To: <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1833957243
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    # set nodedir to prevent node-gyp from downloading headers
> +    # taken from https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific
> +    mkdir -p $HOME/.node-gyp/${nodejs.version}
> +    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
> +    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
> +    export npm_config_nodedir=${nodejs}
> +
> +    yarn --offline --frozen-lockfile install --ignore-scripts --no-progress --non-interactive

```suggestion
    yarn --offline --frozen-lockfile install --ignore-scripts --no-progress --non-interactive

    substituteInPlace node_modules/node-gyp/gyp/pylib/gyp/input.py \
      --replace-fail "from distutils.version import StrictVersion" "from packaging.version import Version as StrictVersion"
```
