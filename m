From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] edgetx: 2.7.2 -> 2.11.0-rc3, expand build for all targets
Date: Wed, 16 Apr 2025 07:55:47 +0000
Message-ID: <398715.rc2046327707@nixpkgs.nixlore.dev>
In-Reply-To: <398715.patch.a5b9b780605a@nixpkgs.nixlore.dev>
References: <398715@nixpkgs.nixlore.dev> <398715.patch.a5b9b780605a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398715#discussion_r2046327707
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +      # With each invocation of `cmakeConfigurePhase` `cmakeFlags` gets
> +      # prepended to, so it has to be reset.
> +      cmakeFlags=()
> +      appendToVar cmakeFlags $cmakeCommonFlags $BUILD_OPTIONS
> +      pushd .
> +      cmakeConfigurePhase
> +      ninjaFlags=("libsimulator")
> +      ninjaBuildPhase libsimulator

Oops, the `libsimulator` argument is not meant to be here.
