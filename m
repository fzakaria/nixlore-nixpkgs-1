From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ares: 141 -> 143, switch to CMake build system
Date: Sun, 16 Feb 2025 14:53:00 +0000
Message-ID: <379702.c2661467070@nixpkgs.nixlore.dev>
In-Reply-To: <379702@nixpkgs.nixlore.dev>
References: <379702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379702#issuecomment-2661467070
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Version 143](https://ares-emu.net/news/ares-v143-released) was just released today. Looks like that release fixes a pretty notable regression so I don't know how to go forward with this package.
> 
> Should we leave it as is and get it merged and I can send a separate PR for the v143 update, or should I do it here?
> 
> v143 drops the bundled slang-shaders so I will need to either submit it as a new package or build it separately in this derivation again.

I personally would go directly for version 143, but I’d be fine with packaging version 142 first.

If you do the former, I’d just add a `libretro-shaders` package based on https://github.com/libretro/slang-shaders as a separate commit to this PR:

```
{
  lib,
  stdenv,
  fetchFromGitHub,
  gnumake,
  nix-update-script,
}
stdenvNoCC.mkDerivation {
   pname = "librertro-shaders";
   version = "0-unstable-2025-02-14";

  src = fetchFromGitHub {
    owner = "libretro";
    repo = "slang-shaders";
    rev = "130f589cd5a2f3e5df1d6607b82b6771bc8b8446";
    hash = "";
  };

  nativeBuildInputs = [ gnumake ];
  installFlags = [ "PREFIX=${placeholder "out}" ];

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    # …
    platforms = lib.platforms.all;
  };
}
```
