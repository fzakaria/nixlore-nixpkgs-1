From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-runtime: build failure
Date: Mon, 09 Jun 2025 14:51:49 +0000
Message-ID: <414786.c2956033983@nixpkgs.nixlore.dev>
In-Reply-To: <414786@nixpkgs.nixlore.dev>
References: <414786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414786#issuecomment-2956033983
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be failing on hydra.  Any change this is due to some local setting or running out of space in /build/?

I tried to reproduce this with:

```
nix build --builders '' --option build-use-substitutes false --option binary-caches '' --option substituters '' nixpkgs/release-25.05#dotnetCorePackages.dotnet_8.vmr --rebuild
```

but it built okay.
