From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xonsh: adding custom patches causes collision
Date: Sat, 18 Jan 2025 17:41:44 +0000
Message-ID: <374841.c2599804420@nixpkgs.nixlore.dev>
In-Reply-To: <374841@nixpkgs.nixlore.dev>
References: <374841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374841#issuecomment-2599804420
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you need to override the python package set passed to xonsh wrapper.

```nix
xonsh.override {
  python3 = python3.override {
    packageOverrides = pyfinal: pyprev: {
      xonsh = pyprev.xonsh.overrideAttrs (finalAttrs: {
        patches = (finalAttrs.patches or []) ++ [
          ./0001-my-patch.patch
        ];
      })
    };
  };
}
```

Does this work for you?
