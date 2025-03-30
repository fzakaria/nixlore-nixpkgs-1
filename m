From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr4_13: fix Issue #379757
Date: Sun, 30 Mar 2025 20:53:16 +0000
Message-ID: <391183.rc2020250317@nixpkgs.nixlore.dev>
In-Reply-To: <391183.patch.486f01cdfce8@nixpkgs.nixlore.dev>
References: <391183@nixpkgs.nixlore.dev> <391183.patch.486f01cdfce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391183#discussion_r2020250317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
> @@ -119,6 +119,9 @@ in {
>        # not available in a sandboxed build.
>        "-DANTLR_BUILD_CPP_TESTS=OFF"
>      ];
> +    extraPatches = [
> +      ./include-dir-issue-379757.patch
> +    ];

Could have been a `substituteInPlace`, but it's not a big deal.
