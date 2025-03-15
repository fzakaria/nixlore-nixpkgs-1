From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: fix build failure
Date: Sat, 15 Mar 2025 11:10:51 +0000
Message-ID: <389711.c2726448516@nixpkgs.nixlore.dev>
In-Reply-To: <389711@nixpkgs.nixlore.dev>
References: <389711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389711#issuecomment-2726448516
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding to the linked issue, ~~but isn't #388905 the better fix?~~ (with the other PR `libfprint-2-tod1-vfs0090` still fails to build, just with a different issue...)

As this overlay works for me:
```nix
  fixups = final: prev: {
    # can be removed when https://github.com/NixOS/nixpkgs/pull/389711 is merged
    libfprint = prev.libfprint.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ prev.nss ];
    });
  };

```
I guess this closes #390101 then.
