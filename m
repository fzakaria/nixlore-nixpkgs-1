From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Tue, 13 Aug 2024 22:38:20 +0000
Message-ID: <329939.rc1716032105@nixpkgs.nixlore.dev>
In-Reply-To: <329939.patch.9443df541aa7@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.patch.9443df541aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1716032105
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -14,10 +15,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      #   https://github.com/microsoft/vcpkg-tool/blob/d272c0d4f5175b26bd56c6109d4c4935b791a157/src/vcpkg/vcpkgpaths.cpp#L920
> +      #   https://github.com/microsoft/vcpkg-tool/blob/d272c0d4f5175b26bd56c6109d4c4935b791a157/src/vcpkg/configuration.cpp#L718
> +      echo '{ "readonly": true, "usegitregistry": true, "deployment": "Git", "embeddedsha": "'"$VCPKG_BASELINE_COMMIT_SHA"'" }' > vcpkg-bundle.json
> +    '';
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper git ];

Now that we generate `vcpkg-bundle.json` using a `postFetch` hook, I don’t think that `git` needs to be a native build input anymore:

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
