From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: clarify usage of nuget-to-nix in dotnet.section.md
Date: Fri, 02 Feb 2024 23:36:40 +0000
Message-ID: <285655.rc1476873779@nixpkgs.nixlore.dev>
In-Reply-To: <285655.rc1476044203@nixpkgs.nixlore.dev>
References: <285655@nixpkgs.nixlore.dev> <285655.rc1476044203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285655#discussion_r1476873779
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -93,7 +93,11 @@ The `dotnetCorePackages.sdk` contains both a runtime and the full sdk of a given
> [...]
>  
>  * `projectFile` is used for specifying the dotnet project file, relative to the source root. These have `.sln` (entire solution) or `.csproj` (single project) file extensions. This can be a list of multiple projects as well. When omitted, will attempt to find and build the solution (`.sln`). If running into problems, make sure to set it to a file (or a list of files) with the `.csproj` extension - building applications as entire solutions is not fully supported by the .NET CLI.
> -* `nugetDeps` takes either a path to a `deps.nix` file, or a derivation. The `deps.nix` file can be generated using the script attached to `passthru.fetch-deps`. This file can also be generated manually using `nuget-to-nix` tool, which is available in nixpkgs. If the argument is a derivation, it will be used directly and assume it has the same output as `mkNugetDeps`.
> +* `nugetDeps` takes either a path to a `deps.nix` file, or a derivation. The `deps.nix` file can be generated using the script attached to `passthru.fetch-deps`. If the argument is a derivation, it will be used directly and assume it has the same output as `mkNugetDeps`.
> +    * You can also generate the `deps.nix` with `nuget-to-nix`, which is available in `nixpkgs`, to do so you must
> +    * First, enter the directory of the repository that you are packaging
> +    * Then, execute `dotnet restore --packages OUTPUT_DIR` to restore packages to `OUTPUT_DIR` for `nuget-to-nix` to see
> +    * Finally, run `nuget-to-nix OUTPUT_DIR > deps.nix` to generate the list of nuget packages to `deps.nix`, which can then be used by `nugetDeps`

If adding a note, you could have it inline with 4 spaces of indentation, which would make the note look like part of the list item itself and IMO doesn't interrupt the flow of reading.

If you're adding an example, you can add it after the list, and reference the example using `[](#anchor-to-the-example)`.
