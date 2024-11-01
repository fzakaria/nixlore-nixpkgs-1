From: "Theaninova" <Theaninova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.1.1 -> 2.2.0
Date: Fri, 01 Nov 2024 18:10:24 +0000
Message-ID: <352156.c2452348303@nixpkgs.nixlore.dev>
In-Reply-To: <352156@nixpkgs.nixlore.dev>
References: <352156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352156#issuecomment-2452348303
X-GitHub-Login: Theaninova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs fine for me, tested using this overlay
```nix
(orca-slicer.overrideAttrs (
  final: prev: {
    version = "2.2.0";
    src = fetchFromGitHub {
      owner = "SoftFever";
      repo = "OrcaSlicer";
      rev = "v${final.version}";
      hash = "sha256-h+cHWhrp894KEbb3ic2N4fNTn13WlOSYoMsaof0RvRI=";
    };
    patches = builtins.filter (
      p:
      (builtins.baseNameOf p) != "0002-fix-build-for-gcc-13.diff"
      && (builtins.baseNameOf p) != "meshboolean-const.patch"
    ) prev.patches;
  }
))
```
