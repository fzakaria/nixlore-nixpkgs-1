From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyphernetes: init at v0.17.0
Date: Fri, 14 Mar 2025 22:49:13 +0000
Message-ID: <369554.rc1996392965@nixpkgs.nixlore.dev>
In-Reply-To: <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev> <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554#discussion_r1996392965
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +        mkdir -p $out
> +        cp -R dist/* $out/
> +        runHook postInstall
> +      '';
> +    };
> +in
> +buildGoModule {
> +  inherit pname version src;

`nix-update`'s `--subpackage` must be an attribute on the current derivation, so pass `cyphernetes-web-ui` (+ formatting nit):
```suggestion
  inherit
    pname
    version
    src
    cyphernetes-web-ui
    ;

```
