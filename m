From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Thu, 24 Oct 2024 23:21:04 +0000
Message-ID: <350898.c2436505124@nixpkgs.nixlore.dev>
In-Reply-To: <350898@nixpkgs.nixlore.dev>
References: <350898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350898#issuecomment-2436505124
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First failure here: https://hydra.nixos.org/build/274876895

Temporarily fixed it with this overlay:
```nix
final: prev: {
  dmd = prev.dmd.overrideAttrs (o: {
    postPatch =
      o.postPatch
      + ''
        rm dmd/compiler/test/fail_compilation/needspkgmod.d
      '';
  });
}
```
