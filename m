From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix version script with lld 17+
Date: Sun, 16 Jun 2024 02:47:48 +0000
Message-ID: <319976.rc1641598643@nixpkgs.nixlore.dev>
In-Reply-To: <319976.patch.852c13ca9b68@nixpkgs.nixlore.dev>
References: <319976@nixpkgs.nixlore.dev> <319976.patch.852c13ca9b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319976#discussion_r1641598643
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbsd/default.nix b/pkgs/development/libraries/libbsd/default.nix
> @@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
>      url = "https://gitlab.freedesktop.org/libbsd/libbsd.git";
>    };
>  
> +   # Fix undefined reference errors with version script under LLVM.
> +  NIX_LDFLAGS = lib.optionalString (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "--undefined-version";

Is it possible to get around the mass rebuild by using:

```
stdenv.mkDerivation (rec {
  # ...
} // lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") {
  NIX_LDFLAGS = "--undefined-version"
})
```

Or is this too janky?
