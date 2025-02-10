From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 10 Feb 2025 20:54:42 +0000
Message-ID: <375328.rc1949875208@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1949875208
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.142";
> +
> +  src = fetchgit {
> +    fetchSubmodules = true;
> +    url = "https://codeberg.org/xrsh/xrsh.git";
> +    rev = "12f84e4cf72bf1e1268a6a4120594a825a8f66a7";
> +    sha256 = "sha256-0MBBlqL2TWgN94ErI2Joub0Aub5XBxGWXILPDAfiNpc=";
> +  };

Codeberg's infra is based on Gitea, we can use a smarter fetcher here.

```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "xrsh";
    repo = "xrsh";
    rev = "12f84e4cf72bf1e1268a6a4120594a825a8f66a7";
    fetchSubmodules = true;
    hash = "sha256-0MBBlqL2TWgN94ErI2Joub0Aub5XBxGWXILPDAfiNpc=";
  };
```
