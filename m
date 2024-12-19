From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:32:54 +0000
Message-ID: <354137.rc1891437665@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.12c6e6224f25@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.12c6e6224f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891437665
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/headers.nix b/pkgs/os-specific/windows/cygwin/headers.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "mirror";
> +    repo = "newlib-cygwin";
> +    rev = "cygwin-${finalAttrs.version}";
> +    hash = "sha256-ZfT6JhOXLCJOY0vSVz6aKShmtuTN9/0NZ1k1RMSZX4Q=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

This is a static file, so there's no need for patch normalization and fetchurl can be used.
