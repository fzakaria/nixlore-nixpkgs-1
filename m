From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 09:08:40 +0000
Message-ID: <262789.rc1368356023@nixpkgs.nixlore.dev>
In-Reply-To: <262789.patch.d8b20d93adc5@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.patch.d8b20d93adc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368356023
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -57,61 +44,33 @@
> [...]
> +          supportedTargetPlatforms = [ ];
> +        };
> +        hash = artifactHashes.${platform} or "";
> +      };
> +    }).overrideAttrs (
> +      if builtins.pathExists ./artifacts/overrides/${platform}.nix
> +      then callPackage ./artifacts/overrides/${platform}.nix { }
> +      else ({ ... }: { })

Can we move it to a nix file in the `artifacts` directory?
In my opinion it would make more sense to have `artifacts/default.nix` do all of what `mkPlatformArtifacts` does.
