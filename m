From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Thu, 18 Apr 2024 16:37:56 +0000
Message-ID: <298561.rc1571072985@nixpkgs.nixlore.dev>
In-Reply-To: <298561.patch.87eabf9c4def@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev> <298561.patch.87eabf9c4def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1571072985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23151,8 +23151,16 @@ with pkgs;
> [...]
> +    ({
> +      libtiff = callPackage ../development/libraries/libtiff { };
> +      libtiff_4_5 = callPackage ../development/libraries/libtiff/4.5.nix { };
> +      libtiff_and_tools = callPackage ../development/libraries/libtiff/libtiff_and_tools.nix { };
> +    })
> +    libtiff
> +    libtiff_4_5
> +    libtiff_and_tools

The name should probably be libtiff_t otherwise this could also be the variant of the normal libraries but with enabled tools.
