From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: fix build
Date: Thu, 25 Jan 2024 06:43:04 +0000
Message-ID: <282603.rc1465908725@nixpkgs.nixlore.dev>
In-Reply-To: <282603.patch.d96e8482331e@nixpkgs.nixlore.dev>
References: <282603@nixpkgs.nixlore.dev> <282603.patch.d96e8482331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282603#discussion_r1465908725
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -80,10 +80,13 @@ stdenv.mkDerivation rec {
> [...]
> -    "-Wno-error=mismatched-new-delete"
> -  ]);
> +  env.CXXFLAGS = toString [ "-include cstdint" ];
> +
> +  env.NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU (toString [
> +    "-Wno-error=redundant-move"
> +    # Flag needed by GCC 12 but unrecognized by GCC 9 (aarch64-linux default now)
> +    (lib.optional (lib.versionAtLeast stdenv.cc.version "12") "-Wno-error=mismatched-new-delete")

```suggestion
    (lib.optionalString (lib.versionAtLeast stdenv.cc.version "12") "-Wno-error=mismatched-new-delete")
```
