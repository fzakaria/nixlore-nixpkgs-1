From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 07:03:33 +0000
Message-ID: <308718.rc1588814406@nixpkgs.nixlore.dev>
In-Reply-To: <308718.patch.f9e540adaee6@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.patch.f9e540adaee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588814406
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -21,9 +23,22 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # FIXME: remove with the next release
> +    # https://github.com/elkowar/eww/pull/1084 - patch to fix string truncation in eww config
> +    (fetchpatch {
> +      name = "fix-eww-string-truncation.patch";
> +      url = "https://github.com/elkowar/eww/commit/2c8811512460ce6cc75e021d8d081813647699dc.patch";
> +      hash = "sha256-oYrpuTI8KbMtboOdc8xw3UrAEkLu5xnphgey7koKmrc=";
> +    })
> +  ];

Is there a reason for not just changing the source ref to the commit you're fetching here?
