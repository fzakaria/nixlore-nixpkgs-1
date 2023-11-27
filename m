From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polyml: enable tests
Date: Mon, 27 Nov 2023 15:47:16 +0000
Message-ID: <264385.rc1406369088@nixpkgs.nixlore.dev>
In-Reply-To: <264385.rc1376446896@nixpkgs.nixlore.dev>
References: <264385@nixpkgs.nixlore.dev> <264385.rc1376446896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264385#discussion_r1406369088
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -24,12 +31,9 @@ stdenv.mkDerivation rec {
> [...]
> -    owner = "polyml";
> -    repo = "polyml";
> -    rev = "v${version}";
> -    sha256 = "sha256-72wm8dt+Id59A5058mVE5P9TkXW5/LZRthZoxUustVA=";
> -  };
> +  doCheck = true;
> +
> +  checkPhase = "make check";

I've been getting that from time to time as well, try

```suggestion
  checkTarget = "check";
```

If this doesn't work, then

```suggestion
  checkPhase = ''
    runHook preCheck
    make check
    runHook postCheck
  '';
```
