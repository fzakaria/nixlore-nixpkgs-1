From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32, python3Packages.wxpython: update to libsoup_3
Date: Mon, 14 Apr 2025 13:21:17 +0000
Message-ID: <398405.rc2042127039@nixpkgs.nixlore.dev>
In-Reply-To: <398405.patch.17ddcf7c4535@nixpkgs.nixlore.dev>
References: <398405@nixpkgs.nixlore.dev> <398405.patch.17ddcf7c4535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398405#discussion_r2042127039
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -89,6 +81,12 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/prusa3d/PrusaSlicer/commit/cdc3db58f9002778a0ca74517865527f50ade4c3.patch";
>        hash = "sha256-zgpGg1jtdnCBaWjR6oUcHo5sGuZx5oEzpux3dpRdMAM=";
>      })
> +    (fetchpatch {
> +      # https://github.com/prusa3d/PrusaSlicer/pull/11769
> +      name = "fix-ambiguous-constructors-patch";
> +      url = "https://github.com/prusa3d/PrusaSlicer/pull/11769/commits/910328f3131e24e330808f5d4cb814454dbe201d.patch?full_index=1";

We should vendor this as it could be garbage collected by GitHub since the PR is unmerged.
