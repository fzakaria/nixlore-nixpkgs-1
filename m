From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoof: init at 2.0.4
Date: Wed, 07 Feb 2024 09:59:14 +0000
Message-ID: <285855.rc1481218990@nixpkgs.nixlore.dev>
In-Reply-To: <285855.patch.1bd37c817537@nixpkgs.nixlore.dev>
References: <285855@nixpkgs.nixlore.dev> <285855.patch.1bd37c817537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285855#discussion_r1481218990
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoof/package.nix b/pkgs/by-name/sp/spoof/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "Easily spoof your MAC address in OS X & Linux";
> +    homepage = "https://github.com/feross/spoof";
> +    license = lib.licenses.mit;
> +    mainProgram = "spoof";
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = lib.platforms.all;

```suggestion
```

if not defined defaults to `nodejs.meta.platforms` which should be used, my previous comment was bad - see [buildNpmPackage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/build-npm-package/default.nix). Current meta for nodejs can be found in it's nix file [here](https://github.com/NixOS/nixpkgs/blob/be4596f17b30403478c629b27d87fd914a2b9f8a/pkgs/development/web/nodejs/nodejs.nix) (atm it's `platforms.linux ++ platforms.darwin;`). In this case only packages with more platform restrictions should define `meta`, for example define meta if darwin is unsupported here.
