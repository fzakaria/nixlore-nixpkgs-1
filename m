From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 15 Oct 2024 19:22:43 +0000
Message-ID: <268378.c2414829276@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-2414829276
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Azeirah I've finally gotten a chance to sit down and try this out on an AMD GPU I have (it didn't have NixOS, which is another story).  I'm seeing the exact same error you are.  My attempts so far to override `torch` with `torchWithRocm` have failed.  I see @fazo96 was tracking this same problem in earlier work, and I don't think it got anywhere, though it was due to compilation times and not build failures, I think?  There's a lot of history in this PR :D

https://github.com/NixOS/nixpkgs/issues/268736 implies that we can just use `torchWithRocm`, but I'm not sure how.  I've tried a few different things, with this one being the most promising:

``` nix
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = [(py-final: py-prev: {
        transformers = py-prev.transformers.override {
          torch = py-prev.torchWithRocm;
        };
        safetensors = py-prev.safetensors.override {
          torch = py-prev.torchWithRocm;
        };
        accelerate = py-prev.accelerate.override {
          torch = py-prev.torchWithRocm;
        };
        torchaudio = py-prev.torchaudio.override {
          torch = py-prev.torchWithRocm;
        };
      })];
  })
];
```

@SomeoneSerge you posted about how `torchWithRocm` can build in https://github.com/NixOS/nixpkgs/issues/268736 - is that feasible here?  I'm I simply doing this incorrectly?
