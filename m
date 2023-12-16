From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 16 Dec 2023 18:40:13 +0000
Message-ID: <273769.rc1428884462@nixpkgs.nixlore.dev>
In-Reply-To: <273769.patch.1bdbfd577811@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.patch.1bdbfd577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1428884462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -17,78 +18,92 @@ let
> [...]
>      yarn config --offline set yarn-offline-mirror $yarnOfflineCacheClient
>      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +    cd ~/apps/peertube-cli
> +    yarn config --offline set yarn-offline-mirror $yarnOfflineCacheAppsCli
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +    cd ~/apps/peertube-runner
> +    yarn config --offline set yarn-offline-mirror $yarnOfflineCacheAppsRunner
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress

```suggestion
    for dir in client apps/peertube-cli apps/peertube-runner; do
      cd ~/$dir
      yarn config --offline set yarn-offline-mirror $yarnOfflineCacheClient
      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
      cd -
    done
```
lets make this a bit more compact
