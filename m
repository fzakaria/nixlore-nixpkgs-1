From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt-explorer: init at 0.4.0-beta.6
Date: Sat, 13 Jul 2024 11:31:48 +0000
Message-ID: <323143.rc1676810713@nixpkgs.nixlore.dev>
In-Reply-To: <323143@nixpkgs.nixlore.dev>
References: <323143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323143#discussion_r1676810713
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/MQTT-Explorer/package.nix b/pkgs/by-name/mq/MQTT-Explorer/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +    yarn config --offline set yarn-offline-mirror $offlineCacheApp
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +
> +    cd ../backend
> +    fixup-yarn-lock yarn.lock
> +    yarn config --offline set yarn-offline-mirror $offlineCacheApp
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +    cd ..

```suggestion
    pushd app
    fixup-yarn-lock yarn.lock
    yarn config --offline set yarn-offline-mirror $offlineCacheApp
    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
    popd

    pushd backend
    fixup-yarn-lock yarn.lock
    yarn config --offline set yarn-offline-mirror $offlineCacheApp
    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
    popd
```
