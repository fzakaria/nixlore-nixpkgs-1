From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sat, 15 Feb 2025 20:19:41 +0000
Message-ID: <379702.rc1957185100@nixpkgs.nixlore.dev>
In-Reply-To: <379702.rc1957183325@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev> <379702.rc1957183325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#discussion_r1957185100
X-GitHub-Login: nadiaholmquist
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

I'm impressed I keep messing this up. Something about the naming just alwys gets me - nativeBuildInputs? Native to what? The target? Nope.
