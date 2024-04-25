From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mac-robber: init at 1.02
Date: Thu, 25 Apr 2024 06:01:30 +0000
Message-ID: <289532.rc1578912773@nixpkgs.nixlore.dev>
In-Reply-To: <289532.patch.f5ffe147c877@nixpkgs.nixlore.dev>
References: <289532@nixpkgs.nixlore.dev> <289532.patch.f5ffe147c877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289532#discussion_r1578912773
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mac-robber/package.nix b/pkgs/by-name/ma/mac-robber/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      url = "https://salsa.debian.org/pkg-security-team/mac-robber/-/raw/b6a59d78e2f58fbfab7f1b3ed9b72531d28693ca/debian/patches/10_add-GCC-hardening.patch";
> +      hash = "sha256-OyZbNha82iuaFOnyWyXTD38UakQa8WKlWL3tO9z9/l8=";
> +    })
> +  ];
> +
> +  buildInputs = [
> +    glibc.static
> +  ];

glibc is not required, just need to ignore the default `-static` flag
```suggestion
  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
    "GCC_OPT="
  ];
```
