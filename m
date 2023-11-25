From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 13:06:11 +0000
Message-ID: <269758.rc1404879797@nixpkgs.nixlore.dev>
In-Reply-To: <269758.rc1404694923@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.rc1404694923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1404879797
X-GitHub-Login: CertainLach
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

Current heatshrink version in nixpkgs is only used by prusa-slicer here, so it is possible to switch to fork
However, switching to [kickmaker/heatshrink](https://github.com/kickmaker/heatshrink) doesn't work out-of-the-box.

I think it would be better to apply prusa's patch (https://github.com/atomicobject/heatshrink/pull/77) on our heatshrink version for now.
