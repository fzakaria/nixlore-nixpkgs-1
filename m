From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phraze: set updateScript and add passthru.tests
Date: Fri, 19 Jul 2024 17:53:24 +0000
Message-ID: <326324.rc1684719043@nixpkgs.nixlore.dev>
In-Reply-To: <326324.patch.08f63deadbf0@nixpkgs.nixlore.dev>
References: <326324@nixpkgs.nixlore.dev> <326324.patch.08f63deadbf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326324#discussion_r1684719043
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
> @@ -19,6 +22,18 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    versionCheck = runCommand "${pname}-version-check" {} ''
> +      if [[ `${phraze}/bin/phraze --version` != "${pname} ${version}" ]]; then
> +        echo "Error: program version does not match package version"
> +        exit 1
> +      fi
> +      touch $out
> +    '';
> +  };

```suggestion
    version = testers.testVersion { package = phraze; };
```
