From: "SandWoodJones" <SandWoodJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nifskope is broken on Wayland and unresponsive on X11
Date: Tue, 12 Nov 2024 01:24:03 +0000
Message-ID: <354718.c2469398058@nixpkgs.nixlore.dev>
In-Reply-To: <354718@nixpkgs.nixlore.dev>
References: <354718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354718#issuecomment-2469398058
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solution I found is an [experimental 2.0.dev9 fork](https://github.com/fo76utils/nifskope). Here's an overlay for it:
```nix
nifskope = prev.nifskope.overrideAttrs (oldAttrs: rec {
  version = "v2.0.dev9-20241028";
  src = prev.fetchgit {
    url = "https://github.com/fo76utils/nifskope";
    rev = version;
    hash = "sha256-++Jf3dTdNeQmPIhxyAiwGd4bLqFyKty217/uFSWczng=";
    fetchSubmodules = true;
  };

  patches = [];

  buildInputs = [ qt6.qtbase qt6.qtwayland qt6.qt5compat ];
  nativeBuildInputs = [ qt6.qmake qt6.wrapQtAppsHook ];
});

```
