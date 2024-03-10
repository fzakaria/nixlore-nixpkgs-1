From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Sun, 10 Mar 2024 10:14:28 +0000
Message-ID: <293890.rc1518811908@nixpkgs.nixlore.dev>
In-Reply-To: <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1518811908
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sha256 = "sha256-01PB7FaG8GmPm1U15/3g1CfQwdYmf3ThZFdVh2zUAl4=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildInputs = [ perl ];
> +
> +  CFLAGS = "-fcommon -O2";

```suggestion
  env.NIX_CFLAGS_COMPILE = toString ([
    "-fcommon"
    "-O2"
  ] ++ lib.optional stdenv.cc.isClang "-Wno-error=implicit-int");
```
