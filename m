From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Wed, 16 Oct 2024 19:15:35 +0000
Message-ID: <348149.rc1803666265@nixpkgs.nixlore.dev>
In-Reply-To: <348149.patch.28706f247930@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.patch.28706f247930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1803666265
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,305 @@
> [...]
> +    in
> +    lib.concatMapStringsSep " " (dep: "file://${dep.dist}") saturatedDependencyList;
> +
> +  configurePhase =
> +    let
> +      configureArguments = [
> +        ''chip_project_config_include_dirs=["//.."]''
> +        ''chip_crypto="boringssl"''

Non-blocking fyi comment: I made this change to use boringssl, since upstream was building on a container image provided by upstream that was running old ubuntu with unsupported versions of openssl.

I don't think it's necessary now that we are building with an up-to-date toolchain, so we could substitute this for openssl if we want to.
