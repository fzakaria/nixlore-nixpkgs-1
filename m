From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 04 Aug 2025 20:49:33 +0000
Message-ID: <423686.rc2252556148@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2252556148
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mv dist $out/dist
> +    mv node_modules $out/node_modules
> +    cp package.json $out
> +    # Create wrapper script
> +    makeWrapper ${nodejs-slim_22}/bin/node $out/bin/turborepo-remote-cache \
> +      --add-flags "$out/dist/index.js" \
> +      --set NODE_PATH "$out/node_modules"
> +    runHook postInstall

Please install these (except the binary, that is in the correct place) under a unique folder. One of the problems it can cause is file collision when the user installs it next to another package that uses the same folder structure, for example another package containing `$out/package.json`.

Also it seems to work without `package.json`

```suggestion
    runHook preInstall
    mkdir -p $out/{bin,lib/turborepo-remote-cache}
    mv dist node_modules $out/lib/turborepo-remote-cache/
    # Create wrapper script
    makeWrapper ${nodejs-slim_22}/bin/node $out/bin/turborepo-remote-cache \
      --add-flags "$out/lib/turborepo-remote-cache/dist/index.js" \
      --set NODE_PATH "$out/lib/turborepo-remote-cache/node_modules"
    runHook postInstall
```
