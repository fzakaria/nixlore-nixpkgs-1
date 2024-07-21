From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 16:19:17 +0000
Message-ID: <274052.rc1685772149@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2190360539@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2190360539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685772149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    nativeBuildInputs = [
> +      makeWrapper
> +    ];
> +
> +    offlineCache = fetchYarnDeps {
> +      yarnLock = src + "/yarn.lock";
> +      hash = hashesFile.yarn_offline_cache_hash;
> +    };

```suggestion
    offlineCache = fetchYarnDeps {
    	name = "${pname}-yarn-offline-cache";
      yarnLock = src + "/yarn.lock";
      hash = hashesFile.yarn_offline_cache_hash;
    };
```

Makes the build log much more informative.
