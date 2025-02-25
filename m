From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Tue, 25 Feb 2025 02:47:35 +0000
Message-ID: <375186.rc1968740927@nixpkgs.nixlore.dev>
In-Reply-To: <375186.patch.f9c16aa47688@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev> <375186.patch.f9c16aa47688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#discussion_r1968740927
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
> @@ -94,12 +95,34 @@ buildPythonPackage {
> [...]
> +  '';
> +
> +  # jax-cuda12-plugin contains shared libraries that open other shared libraries via dlopen
> +  # and these implicit dependencies are not recognized by ldd or
> +  # autoPatchelfHook. That means we need to sneak them into rpath. This step
> +  # must be done after autoPatchelfHook and the automatic stripping of
> +  # artifacts. autoPatchelfHook runs in postFixup and auto-stripping runs in the
> +  # patchPhase.

IIRC we used to handle this situation with `patchelf --add-needed` before `autoPatchelfHook`. That way we could get rid of the FIXME below. @SomeoneSerge would prob know better than I?
