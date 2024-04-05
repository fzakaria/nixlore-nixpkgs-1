From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bstone: init at 1.2.12
Date: Fri, 05 Apr 2024 17:38:46 +0000
Message-ID: <301881.rc1554046239@nixpkgs.nixlore.dev>
In-Reply-To: <301881.rc1554002143@nixpkgs.nixlore.dev>
References: <301881@nixpkgs.nixlore.dev> <301881.rc1554002143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301881#discussion_r1554046239
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "bstone";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-wtW595cSoVTZaVykxOkJViNs3OmuIch9nA5s1SqwbJo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gcc12

Hmm, it built just fine for me. Note that you don't need to set `stdenv = gcc12Stdenv` in the attribute set of `stdenv.mkDerivation`, but in a let-block before that, like so:

```nix
let
  stdenv = gcc12Stdenv;
in 
stdenv.mkDerivation
```

Alternatively, you could also entirely substitute `stdenv` with `gcc12Stdenv` and call `gcc12Stdenv.mkDerivation` instead of `stdenv.mkDerivation`, which would even be preferable imo. Sorry for the confusion due to my first suggestion.
