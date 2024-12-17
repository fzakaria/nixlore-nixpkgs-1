From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 16:26:18 +0000
Message-ID: <362278.rc1888836188@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1888822312@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1888822312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1888836188
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,23 +1,33 @@
> [...]
> +        loadDeps =
> +          if nugetDeps != null then
> +            nugetDeps
> +          else if lib.hasSuffix ".nix" sourceFile then
> +            assert (lib.isPath sourceFile);
> +            import sourceFile
> +          else
> +            { fetchNuGet }: builtins.map fetchNuGet (lib.importJSON sourceFile);

The assert is there for legacy reasons really, since it was there for the nix path I just left it there, but I don't think it is really needed honestly.
