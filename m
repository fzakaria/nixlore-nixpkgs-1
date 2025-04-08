From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winePackages: add pinned wine variant for yabridge
Date: Tue, 08 Apr 2025 21:53:41 +0000
Message-ID: <396982.rc2034088434@nixpkgs.nixlore.dev>
In-Reply-To: <396982.rc2034036437@nixpkgs.nixlore.dev>
References: <396982@nixpkgs.nixlore.dev> <396982.rc2034036437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396982#discussion_r2034088434
X-GitHub-Login: 7c6f434c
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

```suggestion
    # NOTE: This is a pinned version with staging patches; don't forget to update them as well
```

… and actually I would be in favour of moving «staging» up in the attribute set, just under the  hash, because it needs to be noticed together with that comment.
