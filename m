From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 05:02:18 +0000
Message-ID: <362278.rc1874615001@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874615001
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

``buildDotnetModule.fetch-deps: use json lockfiles by default`` seems to just have this change; not sure it actually relates to what is used by default.

It feels more like a "fixup" commit for the previous commit?
