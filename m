From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Wed, 26 Mar 2025 10:13:25 +0000
Message-ID: <392965.rc2013804907@nixpkgs.nixlore.dev>
In-Reply-To: <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev> <392965.patch.972cbe56cbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#discussion_r2013804907
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krep/package.nix b/pkgs/by-name/kr/krep/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "krep";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ffR5NVwvuwPdyEP2qKy7f+hX6tQIkMGyMXGopzQjbkI=";
> +  };
> +
> +  buildPhase = ''
> +    ENABLE_ARCH_DETECTION=0 make
> +  '';

```suggestion
  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "ENABLE_ARCH_DETECTION=0"
  ];
```
Actually, do this instead of patching the makefile.
