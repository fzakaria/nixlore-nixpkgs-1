From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 11:31:31 +0000
Message-ID: <262789.rc1368518756@nixpkgs.nixlore.dev>
In-Reply-To: <262789.rc1368356023@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev> <262789.rc1368356023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#discussion_r1368518756
X-GitHub-Login: hacker1024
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

I have moved the overriding logic over. The hash selection remains in the wrapper, to allow people to supply their own hashes by overriding it.
