From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `OVMFFull.fd` [nixos-23.11]
Date: Tue, 27 Feb 2024 22:48:41 +0000
Message-ID: <291898.c1967821802@nixpkgs.nixlore.dev>
In-Reply-To: <291898@nixpkgs.nixlore.dev>
References: <291898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291898#issuecomment-1967821802
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by https://github.com/NixOS/nixpkgs/pull/291054 as upstream dropped this Csm directory. This didn't affect master/unstable as CSM is no longer enabled by default there.

I'll get a fix in but need to do some extra testing to make sure it actually fixes CSM.

If you don't need CSM (legacy BIOS/MBR boot), you can work around this by overriding to disable it.

```nix
(OVMFFull.override { csmSupport = false; }).fd
```
