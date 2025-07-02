From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 12:47:15 +0000
Message-ID: <419604.c3027750463@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3027750463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did `rm -rf ~/.cache/nixpkgs-review` before this one
> 
> I believe that should be enough, no?

No, this does not get rid of the relevant paths in the `/nix/store`.



> > OR the derivation is non-deterministic and for some reason it leads to two different hashes on our two machines.
> 
> Does running it again on gh actions gets you the same mismatched hash (i.e 2jkpSTUI... on x86)? Might be deterministic but depending on something else that is different?



> Does running it again on gh actions gets you the same mismatched hash (i.e 2jkpSTUI... on x86)?

Yes. I retried 5 mins ago:
```
 error: hash mismatch in fixed-output derivation '/nix/store/6sqdwbivsvf3gs5p5raw60ymn2xvbwd2-opencode-0.1.169-node-modules.drv':
         specified: sha256-TYjcA7MTfOKkvTwGSK1SotMDIH9xag79dikf6hMF8us=
            got:    sha256-2jkpSTUI/SBEFvVQDoGcXCe77beHupFP+BgU/K8PQ0M=
```



> Might be deterministic but depending on something else that is different?

Yes, this is probably what is happening. I can build it just fine on my `x86_64-linux` system.
