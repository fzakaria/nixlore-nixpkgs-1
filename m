From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: add gfx1200 and gfx1201 to gpuTargets
Date: Tue, 10 Jun 2025 00:31:34 +0000
Message-ID: <414610.c2957368012@nixpkgs.nixlore.dev>
In-Reply-To: <414610@nixpkgs.nixlore.dev>
References: <414610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414610#issuecomment-2957368012
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fyi you can save manually passing in clr with an overlay like in the initial post by using overrideScope:

```nix
{
  rocmPackages_6 = prev.rocmPackages_6.overrideScope (fs: ps: {
      clr = (prev.rocmPackages.clr.override {
          localGpuTargets = [ "gfx1201" ];
      }).overrideAttrs (oldAttrs: {
        passthru = oldAttrs.passthru // {
          gpuTargets = oldAttrs.passthru.gpuTargets ++ [ "gfx1201" ];
        };
      });
  });
}
```
