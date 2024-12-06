From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:38:25 +0000
Message-ID: <362278.rc1872937598@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872937598
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -68,6 +101,8 @@ attrs
>              isExecutable = true;
>              inherit cacert;
>              nugetToNix = nuget-to-nix;
> +            nugetToJson = nuget-to-json;
> +            jq = jq;
>              nixfmt = nixfmt-rfc-style;
>            };

General cleanup idea: Could we pass the exes in via a bin-path instead of explicitly substituting them? Like how its done in `nuget-to-json`.
