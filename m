From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: Adding sparse protocol
Date: Tue, 16 Apr 2024 19:05:28 +0000
Message-ID: <304583.rc1567825763@nixpkgs.nixlore.dev>
In-Reply-To: <304583.patch.e6dc0fb1a1e4@nixpkgs.nixlore.dev>
References: <304583@nixpkgs.nixlore.dev> <304583.patch.e6dc0fb1a1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304583#discussion_r1567825763
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -117,9 +119,13 @@ let
>        gitParts = parseGit pkg.source;
>        registryIndexUrl = lib.removePrefix "registry+" pkg.source;
>      in
> -      if lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries then
> +      if ( lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries )
> +        || ( lib.hasPrefix "sparse+" pkg.source && builtins.hasAttr pkg.source registries ) then

This is definitely a nit, but I'm not sure about the formatting of the parentheses here, maybe it should be this? Not really too big of a deal though, as `if (` hasn't been used anywhere in this file before. Will let others weigh in.

```suggestion
      if (lib.hasPrefix "registry+" pkg.source && builtins.hasAttr registryIndexUrl registries)
        || (lib.hasPrefix "sparse+" pkg.source && builtins.hasAttr pkg.source registries) then
```
