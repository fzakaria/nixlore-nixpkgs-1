From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Fri, 06 Jun 2025 03:51:33 +0000
Message-ID: <411350.rc2131452223@nixpkgs.nixlore.dev>
In-Reply-To: <411350.rc2129288326@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.rc2129288326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2131452223
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,40 +1,72 @@
> [...]
> +    hash = "sha256-cuddvrksLm65o0y1nXT6tcLubzKgMkqJQF9hZdWgg3Q=";
>    };
>  
> -  patches = [
> -    ./disable-dprint-dstBundler.patch
> -  ];
> +  postPatch = ''
> +    ln -s '${./package-lock.json}' package-lock.json

Using `cp` also results in the same error, whose details remain unknown. This issue does not seem entirely consistent with `pkgs/by-name/ty/typescript/disable-dprint-dstBundler.patch`.

```diff
-      ln -s '${repoSrc}/package-lock.json' package-lock.json
+      cp '${repoSrc}/package-lock.json' package-lock.json
```

```
Installing dependencies
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/@dprint%2ftypescript failed: cache mode is 'only-if-cached' but no cached response is available.
npm error A complete log of this run can be found in: /build/cache/_logs/2025-06-06T03_43_03_631Z-debug-0.log

ERROR: npm failed to install dependencies
```

I have not attempted to patch package-lock.json using jq. Therefore, I submitted https://github.com/NixOS/nixpkgs/pull/414404 to reduce the package-lock.json size. This PR functions as expected, allowing all dependent packages to build successfully after the changes, with the only exception being the npmDepsHash update in updateScript.
