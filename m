From: "Parsifa1" <Parsifa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add `direct-headers` lib in `fastfetch` for Nixos-wsl's GPU output
Date: Fri, 02 Aug 2024 22:19:23 +0000
Message-ID: <331842.c2266209398@nixpkgs.nixlore.dev>
In-Reply-To: <331842@nixpkgs.nixlore.dev>
References: <331842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331842#issuecomment-2266209398
X-GitHub-Login: Parsifa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that only one overlay is needed, close pr.
```nix
    (final: prev: {
      fastfetch =
        (prev.fastfetch.override {})
        .overrideAttrs (oldAttrs: {
          buildInputs = oldAttrs.buildInputs ++ [pkgs.directx-headers];
          cmakeFlags = oldAttrs.cmakeFlags ++ [(lib.cmakeBool "ENABLE_DIRECTX_HEADERS" true)];
        });
    })
```
