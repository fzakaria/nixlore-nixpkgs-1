From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 04 Aug 2025 20:37:57 +0000
Message-ID: <423686.rc2252535230@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2252535230
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mv node_modules $out/node_modules
> +    cp package.json $out
> +    # Create wrapper script
> +    makeWrapper ${nodejs-slim_22}/bin/node $out/bin/turborepo-remote-cache \
> +      --add-flags "$out/dist/index.js" \
> +      --set NODE_PATH "$out/node_modules"
> +    runHook postInstall
> +  '';

This allows automatic updates that you can later use, or the update bot. More info: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

```suggestion
  '';
  
  passthru.updateScript = nix-update-script { };
```
