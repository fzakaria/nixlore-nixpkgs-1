From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 16:18:09 +0000
Message-ID: <362278.rc1888821165@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1888821165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -6,12 +6,39 @@
> [...]
> +    ```nix
> +    { fetchNuGet }:
> +    [
> +      (fetchNuGet { pname = "AsyncIO"; version = "0.1.69"; hash = "sha256-JQKq/U71NQTfPuUqj7z5bALe+d7G1o3GcI8kvVDxy6o="; })
> +    ]
> +    ```
> +
> +    or a JSON file with arguments to `fetchNupkg`:

Maybe we drop documentation for the legacy pattern here?

If not, it should
1. mention JSON _before_ nix
2. Replace _"Should be a list of calls to"_ with _"Should be a function that returns a list of derivations"_
3. Mention that this pattern is deprecated
