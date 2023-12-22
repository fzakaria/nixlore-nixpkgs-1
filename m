From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-helper: fix build on aarch64
Date: Fri, 22 Dec 2023 01:47:24 +0000
Message-ID: <275907.rc1434641847@nixpkgs.nixlore.dev>
In-Reply-To: <275907.patch.68491006e31b@nixpkgs.nixlore.dev>
References: <275907@nixpkgs.nixlore.dev> <275907.patch.68491006e31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275907#discussion_r1434641847
X-GitHub-Login: aidalgol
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

I think for an open upstream PR, we should vendor the patch (download and commit it alongside the `default.nix` file), because if at any point the PR branch is rebased, which is not uncommon, the commit will be garbage collected and `fetchpatch` will fail to build.
