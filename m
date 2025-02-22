From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cubicsdr: fails to launch due to Illegal Instruction
Date: Sat, 22 Feb 2025 19:28:00 +0000
Message-ID: <384082.c2676362499@nixpkgs.nixlore.dev>
In-Reply-To: <384082@nixpkgs.nixlore.dev>
References: <384082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384082#issuecomment-2676362499
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I had encountered this as well but hadn't gotten anywhere on debugging it. Turns out it's due to liquid-dsp 1.6.0. When I use an overlay to force cubicsdr to build and use liquid-dsp 1.5.0, then the app starts normally. 

```nix
final: prev: {
  cubicsdr = prev.cubicsdr.override ({
    liquid-dsp = final.liquid-dsp.overrideAttrs (attrs: {
      src = final.fetchFromGitHub {
        owner = "jgaeddert";
        repo = "liquid-dsp";
        rev = "v1.5.0";
        hash = "sha256-EvCxBwzpi3riSBhlHr6MmIUYKTCp02y5gz7pDJCEC1Q=";
      };
    });
  });
}
```

I could update the cubicsdr package itself to override its liquid-dsp input so it builds the 1.5.0 version for its private use, though I'm not sure if this is a normal practice within nixpkgs. We could also put in an issue with upstream to support liquid-dsp 1.6.0, but that repo doesn't see a lot of activity these days. Adding our own patch to support 1.6.0 would be another potential option, but it might be a bit over my head at this point.
