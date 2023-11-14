From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.rocmSupport: init option
Date: Tue, 14 Nov 2023 13:40:18 +0000
Message-ID: <267334.c1810224484@nixpkgs.nixlore.dev>
In-Reply-To: <267334@nixpkgs.nixlore.dev>
References: <267334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267334#issuecomment-1810224484
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having these top-level options to gate features is essential to being able to push down other configuration options into a set of modules (like what I've been working on with #256324).

I adore @SomeoneSerge's idea of eventually moving to a more general `accelerators` attribute set similar to

```nix
config.accelerators.cuda.enable # config.coprocessor, whatever
config.accelerators.cuda.gencodes
config.accelerators.rocm.enable
config.accelerators.rocm.targets
```

because there are so many more accelerators than just CUDA and ROCm (like Intel's GPUs!).

That said, I think this is great first step!
