From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Tue, 04 Jun 2024 21:06:35 +0000
Message-ID: <316975.rc1626603821@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.c1cb18cd9e20@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.c1cb18cd9e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1626603821
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +    rev = "v${wivrnVersion}";
> +    hash = "sha256-RVRbL9hqy9pMKjvzwaP+9HGEfdpAhmlnnvqZsEGxlCw=";
> +  };
> +
> +  monadoVersion = builtins.head (builtins.elemAt (builtins.split
> +    "monado\n +GIT_TAG +([A-Za-z0-9]+)"
> +    (builtins.readFile (wivrnSrc + "/CMakeLists.txt"))
> +  ) 1);

This causes import-from-derivation, which is disallowed in Nixpkgs. Furthermore this doesn't actually give us any guarantees as a changed rev doesn't automatically update the source's hash.

I'd propose setting the `hash` to a fixed value and then checking if it matches the CMakeLists.txt in `postUnpack` of WiVRn
