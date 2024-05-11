From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Sat, 11 May 2024 21:58:36 +0000
Message-ID: <305316.c2106040646@nixpkgs.nixlore.dev>
In-Reply-To: <305316@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#issuecomment-2106040646
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new changes are working for me. And I'm able to use the same override pattern that @LordGrimmauld mentioned to override xonsh `src` and wrapper `extraPackages`. I'm haven't used xonsh as a python library; while I've run some basic examples importing xonsh with python, I haven't tested that thoroughly.

```nix
package = let xonsh = pkgs.xonsh.overridePythonAttrs (old: {
  src = pkgs.fetchgit { ... };
}); in xonsh.wrapper.override {
  inherit xonsh;
  extraPackages = ps: [ 
    ... 
  ];
};
```
