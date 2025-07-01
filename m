From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 15:44:48 +0000
Message-ID: <419604.c3024578826@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3024578826
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 
> error: hash mismatch in fixed-output derivation '/nix/store/6sqdwbivsvf3gs5p5raw60ymn2xvbwd2-opencode-0.1.169-node-modules.drv':
> 
>          specified: sha256-TYjcA7MTfOKkvTwGSK1SotMDIH9xag79dikf6hMF8us=
> 
>             got:    sha256-2jkpSTUI/SBEFvVQDoGcXCe77beHupFP+BgU/K8PQ0M=
> 
> ```

I'm not sure, but it seems that node-modules is not 100% reproducible even with `--no-cache`. ~Varying hashes might be caused by unfixed versions in `bun.lock`, for example https://github.com/sst/opencode/blob/33b5fe236a204a3d1d935a94e1d1d5f3a6f312a8/bun.lock#L33.~ Never mind, after some googling I know what `catalog:` is for.
