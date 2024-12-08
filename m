From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 05:05:34 +0000
Message-ID: <362278.rc1874615349@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1874615001@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1874615001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874615349
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
> @@ -7,7 +7,7 @@ LOCKFILE_OUTPUT="$1"
>  
>  genericBuild
>  
> -nuget-to-json "${NUGET_PACKAGES%/}" | jq . >deps.json
> +nuget-to-json "${NUGET_PACKAGES%/}" >deps.json

Ah, stepping through I've noticed a few other commits have unrelated changes that should probably have been in different commits;

e.g. [`c6af33c` (#362278)](https://github.com/NixOS/nixpkgs/pull/362278/commits/c6af33c0fc018c52900a896b2d6b327b7c5eb29c) also contains changes to `mkNugetDeps`
