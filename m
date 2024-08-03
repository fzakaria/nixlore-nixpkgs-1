From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Sat, 03 Aug 2024 07:10:03 +0000
Message-ID: <331862.rc1702570505@nixpkgs.nixlore.dev>
In-Reply-To: <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702570505
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "gk-cli";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/gitkraken/gk-cli/releases/download/v${version}/gk_${version}_Linux_x86_64.zip";
> +    hash = "sha256-BZO8MVFxIXXB+9v4yB9XcZ0E68xOIUL7Mot7PZ+5M1U=";
> +    stripRoot = false;
> +  };

Here's my take on supporting multiple platforms, note that I've left out several of the platforms that are available upstream in the example below, yet I'd recommend adding them to this PR.
```suggestion
  src = let
    source = {
      x86_64-linux = {
        system = "Linux_x86_64";
        hash = "sha256-BZO8MVFxIXXB+9v4yB9XcZ0E68xOIUL7Mot7PZ+5M1U=";
      };
      aarch64-darwin= {
        system = "macOS_arm64";
        hash = "sha256-0zXnZcA0M1qz9c0cSQExri9CtqShPj3HTbkgS1Lsf5k=";
      };
      # TODO: Add entries for other supported gk-cli systems and their architecture
    }.${stdenv.system};
  in fetchzip {
    inherit (source) hash;
    url = "https://github.com/gitkraken/gk-cli/releases/download/v${finalAttrs.version}/gk_${finalAttrs.version}_${source.system}.zip";
    stripRoot = false;
  };
```
