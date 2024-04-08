From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocblas times out on hydra
Date: Mon, 08 Apr 2024 10:25:28 +0000
Message-ID: <301937.c2042391075@nixpkgs.nixlore.dev>
In-Reply-To: <301937@nixpkgs.nixlore.dev>
References: <301937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301937#issuecomment-2042391075
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build is quite flaky recently, yes. Sometimes it fails, sometimes it succeeds: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rocmPackages.rocblas.x86_64-linux/all When I looked last week I think I saw more timeouts than now.
> 
> My guess is that it times out because `composable_kernel` is not cached, and that this issue will go away once #299589 is merged.

Are you sure that that is actually the cause? It looks like that sometimes hydra is a little slower at building the package, and it exceeds the two hours timeout. Raising the hydra timeout should be enough to always fix these kind of build failures.
