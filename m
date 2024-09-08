From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.fetchNupkg: override avalonia to include upstream fix
Date: Sun, 08 Sep 2024 13:01:38 +0000
Message-ID: <340493.rc1749225310@nixpkgs.nixlore.dev>
In-Reply-To: <340493.patch.c8a0f01473bc@nixpkgs.nixlore.dev>
References: <340493@nixpkgs.nixlore.dev> <340493.patch.c8a0f01473bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340493#discussion_r1749225310
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -17,6 +17,41 @@
> [...]
> +        brokenInjectAvaloniaXamlOutput = ''BeforeTargets="CopyFilesToOutputDirectory;BuiltProjectOutputGroup"'';
> +
> +        fixedInjectAvaloniaXamlOutput = ''BeforeTargets="CopyFilesToOutputDirectory;BuiltProjectOutputGroup;ComputeResolvedFilesToPublishList"'';
> +
> +        postUnpack = ''
> +          substituteInPlace {build,buildTransitive}/AvaloniaBuildTasks.targets \
> +            --replace-fail "$brokenInjectAvaloniaXamlOutput" "$fixedInjectAvaloniaXamlOutput"
> +        '';

```suggestion
        postPatch = ''
          substituteInPlace {build,buildTransitive}/AvaloniaBuildTasks.targets \
            --replace-fail 'BeforeTargets="CopyFilesToOutputDirectory;BuiltProjectOutputGroup"' \
                           'BeforeTargets="CopyFilesToOutputDirectory;BuiltProjectOutputGroup;ComputeResolvedFilesToPublishList"'
        '';
```
