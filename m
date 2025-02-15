From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 20:04:44 +0000
Message-ID: <379702.rc1957183325@nixpkgs.nixlore.dev>
In-Reply-To: <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.patch.01cf1a2ae913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957183325
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares/package.nix b/pkgs/by-name/ar/ares/package.nix
> @@ -2,58 +2,81 @@
> [...]
> +    postPatch = ''
> +      substituteInPlace Makefile \
> +        --replace-fail /usr '$(out)'
> +    '';
> +
> +    buildInputs = [
> +      gnumake
> +    ];

Is `make` actually used at run‐time? Otherwise I’d suggest to put this in `nativeBuildInputs`:

```suggestion
    nativeBuildInputs = [
      gnumake
    ];
```
