From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.3.2 -> 9.3.3
Date: Wed, 28 May 2025 14:39:23 +0000
Message-ID: <411678.c2916599944@nixpkgs.nixlore.dev>
In-Reply-To: <411678@nixpkgs.nixlore.dev>
References: <411678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411678#issuecomment-2916599944
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> investigate why GitHub aarch64 runner can't build tests

It's probably because of

```log
error: a 'aarch64-linux' with features {kvm} is required to build '/nix/store/v4h6br3jg4h5835gyp2hifafyn4140xq-nixos-disk-image.drv', but I am a 'aarch64-linux' with features {benchmark, big-parallel, nixos-test, uid-range}
```

Which is required in

https://github.com/NixOS/nixpkgs/blob/1bcbf9e0a8811c218c74e372ff505ffe534bc61d/nixos/lib/testing/run.nix#L49-L55
