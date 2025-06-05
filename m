From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peertube: 7.0.1 -> 7.2.1
Date: Thu, 05 Jun 2025 19:14:24 +0000
Message-ID: <397648.rc2129940157@nixpkgs.nixlore.dev>
In-Reply-To: <397648.patch.24040eb0f278@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev> <397648.patch.24040eb0f278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648#discussion_r2129940157
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
> @@ -106,6 +106,42 @@ stdenv.mkDerivation rec {
>      cd ~/client
>      yarn config --offline set yarn-offline-mirror $yarnOfflineCacheClient
>      yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +
> +    substituteInPlace package.json \
> +      --replace-fail '"sass-embedded":' '"sass":'

I am surprised this didn't need a yarn.lock file update. but okay if this works.
