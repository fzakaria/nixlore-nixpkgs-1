From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 03:48:11 +0000
Message-ID: <269758.rc1404712387@nixpkgs.nixlore.dev>
In-Reply-To: <269758.rc1404694923@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.rc1404694923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1404712387
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -66,9 +69,27 @@ let
> [...]
> +let
> +  src = fetchFromGitHub {
> +    owner = "prusa3d";
> +    repo = "PrusaSlicer";
> +    hash = "sha256-S0z2v6knkQ+xlABB1zedEGtlxA/65X/vxLh304StfbE=";
> +    rev = "version_${finalAttrs.version}";
> +  };
> +  heatshrink-cmake = heatshrink.overrideAttrs (old: {

upstream pr exists https://github.com/atomicobject/heatshrink/pull/77 but upstream hasn't seen any changes since 7 years
