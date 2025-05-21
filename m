From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright-driver: use upstream chromium build
Date: Wed, 21 May 2025 21:50:20 +0000
Message-ID: <383876.c2899328703@nixpkgs.nixlore.dev>
In-Reply-To: <383876@nixpkgs.nixlore.dev>
References: <383876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383876#issuecomment-2899328703
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I believe the hash for x86_64-linux is wrong:

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.playwright-test;
  };
}
```

```
nix run

error: hash mismatch in fixed-output derivation '/nix/store/87wxmfp51hmr4fjciww25q9bwv321l50-source.drv':
         specified: sha256-9bK8HOGoQY5kYYfJypYHeuAoVlXIh/1tv1IsXPpUTpA=
            got:    sha256-7oQQCAIt1VJiMNFEJO40K8oENK/L0BICXm2D/3fZ8bA=
error: 1 dependencies of derivation '/nix/store/d6272la60vczdwnf9hr8lpzy49hm77kz-playwright-chromium.drv' failed to build
error: 1 dependencies of derivation '/nix/store/snrv9319cwjldcd8drl1dajxp2qxi41x-playwright-browsers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1d62fxvpmwn3x8paddpgfxsrzh4kr86d-nix-shell-env.drv' failed to build
```

Edit: Whoops already fixed on master: https://github.com/NixOS/nixpkgs/pull/409116
