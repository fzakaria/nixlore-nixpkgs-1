From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 08 Nov 2024 20:47:40 +0000
Message-ID: <354535.r2424894658@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#pullrequestreview-2424894658
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested with `hello` made structured built with `runInLinuxVM`. LGTM!

```sh
nix-build --no-out-link --expr "with (import ./. { }); vmTools.runInLinuxVM (hello.overrideAttrs { __structuredAttrs = true; })"
```

Adding a test under `pkgs.tests` would be great, but that's not a blocker.

I'm unfamiliar with the implementation of `vm.nix`-related build helpers. Having another pair of eyes from someone familiar with this topic would be safer.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
