From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Tue, 15 Oct 2024 14:04:02 +0000
Message-ID: <348786.rc1801242433@nixpkgs.nixlore.dev>
In-Reply-To: <348786.rc1801202373@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev> <348786.rc1801202373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#discussion_r1801242433
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -360,6 +371,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>      "--enable-framework=${placeholder "out"}/Library/Frameworks"
>    ] ++ optionals (pythonAtLeast "3.13") [
>      (enableFeature enableGIL "gil")
> +    (enableFeature enableJIT "experimental-jit")

Yes, sounds like a reasonable choice for an experimental feature.
