From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dash: 2.14.1 -> 2.14.2
Date: Sat, 09 Dec 2023 00:18:54 +0000
Message-ID: <271227.rc1421133516@nixpkgs.nixlore.dev>
In-Reply-To: <271227.patch.0b660fdd45b0@nixpkgs.nixlore.dev>
References: <271227@nixpkgs.nixlore.dev> <271227.patch.0b660fdd45b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271227#discussion_r1421133516
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -65,12 +64,12 @@ buildPythonPackage rec {
>  
>      export HOME=$(mktemp -d)
>  
> -    yarn config --offline set yarn-offline-mirror ${yarnDeps}
> +    yarn config --offline set yarn-offline-mirror $yarnOfflineCache

```suggestion
    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
```

`yarnOfflineCache` is not considered as environment variable with `__structuredAttrs` enabled.
