From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchYarnDeps: fix by deduplicating requests
Date: Fri, 23 Aug 2024 17:39:57 +0000
Message-ID: <336784.c2307531166@nixpkgs.nixlore.dev>
In-Reply-To: <336784@nixpkgs.nixlore.dev>
References: <336784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336784#issuecomment-2307531166
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that the specific error I'm getting might be happening because during `fetchYarnDeps` both `nix-prefetch-git` commands are running in parallel, but `nix-prefetch-git` is still failing (i.e. returning a non-0 exit code) for me if I run the following command twice in sequence:
```sh
nix-prefetch-git --out csarven_green_turtle.tmp --url https://github.com/csarven/green-turtle --rev 081ae1c39591e7502ac5f9c121253e18122d2a71 --builder
```

The command is failing with the following error: https://gist.github.com/feathecutie/6572953cb612c121083adaae52849091

It makes sense that `nix-prefetch-git` exits with a non-zero error code here, since the directory it's trying to fetch simply already exists, so this might very well be intended behaviour.
Still, it currently breaks `fetchYarnDeps`, so either of these tools have to be fixed.
