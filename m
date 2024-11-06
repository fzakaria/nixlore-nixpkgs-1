From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Wed, 06 Nov 2024 11:46:36 +0000
Message-ID: <353783.rc1830882396@nixpkgs.nixlore.dev>
In-Reply-To: <353783.rc1830230225@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev> <353783.rc1830230225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#discussion_r1830882396
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # Upstream composer.json file is missing the name, description and license fields
> +  composerStrictValidation = false;
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)
> +    yarn config --offline set yarn-offline-mirror $offlineCache

:thinking: 

I think their `yarn.lock` is out of sync with with their `package.json`.

`package.json` requires `^9.8.8`
https://github.com/InvoicePlane/InvoicePlane/blob/5af4e5fa6198a194c2304a0349257a6f82e2c1fd/package.json#L15

`yarn.lock` has an entry for `^9.8.6` (the key should match exactly what's in `package.json`)
https://github.com/InvoicePlane/InvoicePlane/blob/5af4e5fa6198a194c2304a0349257a6f82e2c1fd/yarn.lock#L212

Sure enough, if you clone the repo and run `yarn install`, `yarn.lock` will be updated with the correct version of `autoprefixer` and many other dependencies.

For now you'll need to store a local copy of this updated `yarn.lock`. But this could/should also be fixed upstream.

```nix
  offlineCache = fetchYarnDeps {
    yarnLock = ./yarn.lock;
    hash = "sha256-t9GYFqKY3YZ/l5LZXIHIgehgvxIbMMuYLwXvvdQaryM=";
  };

  preConfigure = ''
    cp ${./yarn.lock} ./yarn.lock
  '';
```
