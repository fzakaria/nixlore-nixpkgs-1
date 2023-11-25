From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 00:41:36 +0000
Message-ID: <269758.rc1404694923@nixpkgs.nixlore.dev>
In-Reply-To: <269758.patch.a9c11e323a47@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.patch.a9c11e323a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1404694923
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

I'm not sure how to deal with such repackaging. Should be another package created, with CMakeLists.txt/Config.cmake.in vendored from prusa-slicer?
