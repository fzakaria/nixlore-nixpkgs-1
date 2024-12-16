From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 16 Dec 2024 14:56:08 +0000
Message-ID: <362278.rc1886962311@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1886962311
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,23 +1,33 @@
> [...]
> -  }) // {
> -    inherit sourceFile;
> +    paths =
> +      let
> +        loadDeps =
> +          if nugetDeps != null then
> +            nugetDeps
> +          else if lib.hasSuffix ".json" sourceFile then

*.nix here too?
