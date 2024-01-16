From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 16 Jan 2024 23:39:38 +0000
Message-ID: <279927.rc1454207030@nixpkgs.nixlore.dev>
In-Reply-To: <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev> <279927.patch.de87abd74ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#discussion_r1454207030
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -33,20 +41,44 @@ stdenv.mkDerivation rec {
> [...]
> +    inherit
> +      cudaSupport cudaPackages
> +      sse4Support avxSupport;
> +  };
> +
> +  patches = [ ] ++ lib.optional
> +    cudaSupport
> +    useNewCMakePatch;

nit: mv `patches` up to after `src
nit2: `optionals` over `optional`
