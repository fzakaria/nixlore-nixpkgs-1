From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Fri, 08 Nov 2024 07:47:49 +0000
Message-ID: <354253.rc1833853435@nixpkgs.nixlore.dev>
In-Reply-To: <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1833853435
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    ./node_modules/.bin/electron-rebuild -f
> +
> +    substituteInPlace package.json \
> +      --replace-fail "electron-rebuild -f" "echo 0" \
> +      --replace-fail "&& yarn run lint:fix" ""
> +
> +    yarn --offline --frozen-lockfile install --no-progress
> +    patchShebangs node_modules

```suggestion
    mkdir -p node_modules/vscode-ripgrep/bin

    yarn --offline --frozen-lockfile install --no-progress
    patchShebangs node_modules

    sed -i -e 's|path.join(.*);|"${lib.getExe ripgrep}";|' \
      node_modules/vscode-ripgrep/lib/index.js
```
