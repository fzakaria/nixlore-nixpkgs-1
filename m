From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript-10.04.0
Date: Sat, 23 Nov 2024 08:08:35 +0000
Message-ID: <355377.c2495393466@nixpkgs.nixlore.dev>
In-Reply-To: <355377@nixpkgs.nixlore.dev>
References: <355377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355377#issuecomment-2495393466
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how can I apply this fix from #358079 in my current config which uses nixos-unstable for all ghostscript dependencies till this PR is merged?

If you are using flakes you will need to use an overlay. Roughly:

```nix
  inputs = {
    ...
    ghostscript-fix = {
      url = "github:carlocab/nixpkgs/fix-ghostscript"; 
    };
    ...
  };
outputs = {
    ...
    ghostscript-fix,
  }:
...
            nixpkgs.overlays = [
              (final: prev: {
                ghostscript = ghostscript-fix.legacyPackages.${prev.system}.ghostscript;
              })
            ];
...
```

This is working on my system: https://github.com/HPRIOR/nix-config/commit/e517dd1626de81328d79497411e2a4602deaf861
