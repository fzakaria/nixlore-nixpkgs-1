From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Mon, 29 Jul 2024 18:56:56 +0000
Message-ID: <326358.rc1695725578@nixpkgs.nixlore.dev>
In-Reply-To: <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev> <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#discussion_r1695725578
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # --dont-clean-tmp  # skip cleaning the tmp folder as we'll use it in $out.
> +    ./node_modules/.bin/grunt getcollection
> +    # step 3: use grunt to distribute package
> +    # TODO: support aarch64
> +    ./node_modules/.bin/grunt dist \
> +        --platform=none \
> +        --dont-build-nwjs \
> +        --dont-clean-tmp

This looks cleaner, in my opinion:

```suggestion
    # step 1: Copy the `app` derivation into the folder expected for grunt
    cp -r ${app}/* app

    # step 2: Copy the cached `collection` derivation into the cache location
    # so that grunt avoids downloading it
    install -m444 -D ${collection} cache/collection/collection-default.zip

    ./node_modules/.bin/grunt getcollection

    # step 3: use grunt to distribute package
    # TODO: support aarch64
    ./node_modules/.bin/grunt dist \
        --platform=none    `# skip platform-specific steps` \
        --dont-build-nwjs  `# use the nwjs package shipped by Nix` \
        --dont-clean-tmp   `# skip cleaning the tmp folder as we'll use it in $out`
```
