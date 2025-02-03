From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shadps4: Emulator crashes when trying to boot Bloodborne
Date: Mon, 03 Feb 2025 14:25:29 +0000
Message-ID: <376814.c2631151498@nixpkgs.nixlore.dev>
In-Reply-To: <376814@nixpkgs.nixlore.dev>
References: <376814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376814#issuecomment-2631151498
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work in the Qt AppImage of the latest release? https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.6.0

If it does, does it work in:
```nix
shadps4.overrideAttrs (oa: {
  version = "0.6.0";

  src = fetchFromGitHub {
    owner = "shadps4-emu";
    repo = "shadPS4";
    tag = "v.0.6.0";
    fetchSubmodules = true;
    hash = "sha256-uzbeWhokLGvCEk3COXaJJ6DHvlyDJxj9/qEu2HnuAtI=";
  };

  # laptop-controls.patch doesn't apply as-is anymore
  patches = [];
})
```
…as well?

I don't have Bloodborne, so I can not and will not test this myself.
