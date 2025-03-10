From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: fix cross compilation
Date: Mon, 10 Mar 2025 04:42:13 +0000
Message-ID: <387806.rc1986594695@nixpkgs.nixlore.dev>
In-Reply-To: <387806.rc1986302663@nixpkgs.nixlore.dev>
References: <387806@nixpkgs.nixlore.dev> <387806.rc1986302663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387806#discussion_r1986594695
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -83,31 +83,40 @@ let
>      exit 0
>    '';
>    maybeDebugFlag = lib.optionalString (buildType != "release") "--debug";
> +  maybeTargetFlag = lib.optionalString (
> +    stdenv.buildPlatform != stdenv.hostPlatform
> +  ) "--target ${stdenv.hostPlatform.config}";

I'm not sure. The patch I wrote means that applying --target assumes that the rust build artifacts are going to be in `target/${target}/${buildflavor}` instead of `target/${buildflavor}`, so it depends on if cargo puts stuff in that folder when you supply a --target that is the same as the default target.
