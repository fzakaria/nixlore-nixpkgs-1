From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winePackages: add pinned wine variant for yabridge
Date: Tue, 08 Apr 2025 21:37:15 +0000
Message-ID: <396982.rc2034070692@nixpkgs.nixlore.dev>
In-Reply-To: <396982.rc2034036437@nixpkgs.nixlore.dev>
References: <396982@nixpkgs.nixlore.dev> <396982.rc2034036437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396982#discussion_r2034070692
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -160,16 +172,43 @@ rec {
> [...]
> -    inherit (unstable) version;
> -    hash = "sha256-rXA/55rwQSJR247E4H7cQdTtXRmjomRbls7THV3jfcE=";
> -    domain = "gitlab.winehq.org";
> -    owner = "wine";
> -    repo = "wine-staging";
> -    rev = "v${version}";
> +  yabridge = fetchurl rec {
> +    # NOTE: Don't forget to change the hash for staging as well.

No, it wasn't a mistake. Yabridge also pins a version of the staging patches that also needs the hash to be updated when the version is bumped.

It's clearer to see what I mean when looking at the file directly, rather than through github code review:
```nix
yabridge = fetchurl rec {
  # NOTE: Don't forget to change the hash for staging as well.
  version = "9.21";
  url = "https://dl.winehq.org/wine/source/9.x/wine-${version}.tar.xz";
  hash = "sha256-REK0f/2bLqRXEA427V/U5vTYKdnbeaJeYFF1qYjKL/8=";
  inherit (stable) patches;

  ## see http://wiki.winehq.org/Gecko
  gecko32 = fetchurl rec {
    version = "2.47.4";
    url = "https://dl.winehq.org/wine/wine-gecko/${version}/wine-gecko-${version}-x86.msi";
    hash = "sha256-Js7MR3BrCRkI9/gUvdsHTGG+uAYzGOnvxaf3iYV3k9Y=";
  };
  gecko64 = fetchurl rec {
    version = "2.47.4";
    url = "https://dl.winehq.org/wine/wine-gecko/${version}/wine-gecko-${version}-x86_64.msi";
    hash = "sha256-5ZC32YijLWqkzx2Ko6o9M3Zv3Uz0yJwtzCCV7LKNBm8=";
  };

  ## see http://wiki.winehq.org/Mono
  mono = fetchurl rec {
    version = "9.3.0";
    url = "https://dl.winehq.org/wine/wine-mono/${version}/wine-mono-${version}-x86.msi";
    hash = "sha256-bKLArtCW/57CD69et2xrfX3oLZqIdax92fB5O/nD/TA=";
  };

  # see https://gitlab.winehq.org/wine/wine-staging
  staging = fetchFromGitLab {
    inherit version;
    hash = "sha256-FDNszRUvM1ewE9Ij4EkuihaX0Hf0eTb5r7KQHMdCX3U=";
    domain = "gitlab.winehq.org";
    owner = "wine";
    repo = "wine-staging";
    rev = "v${version}";

    disabledPatchsets = [ ];
  };
};
```
