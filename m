From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-helper: fix build on aarch64
Date: Fri, 22 Dec 2023 10:10:46 +0000
Message-ID: <275907.rc1434918510@nixpkgs.nixlore.dev>
In-Reply-To: <275907.rc1434641847@nixpkgs.nixlore.dev>
References: <275907@nixpkgs.nixlore.dev> <275907.rc1434641847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275907#discussion_r1434918510
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-helper/default.nix b/pkgs/tools/graphics/vulkan-helper/default.nix
> @@ -22,6 +23,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> +  patches = [
> +    # Fixes build on aarch64. Can be removed as soon as this PR is merged:
> +    # https://github.com/imLinguin/vulkan-helper-rs/pull/3
> +    (fetchpatch {
> +      name = "fix-aarch64-build.patch";
> +      url = "https://github.com/imLinguin/vulkan-helper-rs/commit/577400410cb7da220ab2e91c3a5ba861ccf2feca.patch";

I didn´t consider that, thanks!

I've force-pushed an according change: https://github.com/NixOS/nixpkgs/commit/68491006e31b1126a30bf4a61d7996fdb3db2280
