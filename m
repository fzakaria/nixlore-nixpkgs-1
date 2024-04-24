From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Wed, 24 Apr 2024 15:47:09 +0000
Message-ID: <298388.rc1578124536@nixpkgs.nixlore.dev>
In-Reply-To: <298388.rc1545510480@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.rc1545510480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1578124536
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix

You're right, it's fixed on master now.

If we merge this PR as is `rocblas` will no longer be cached.

I think a better argument might be that not having `composable_kernel` in cache is a much bigger issue than not having `rocblas` in cache, since
1. `rocblas` only takes 20 minutes to build, orders of magnitude less than `composable_kernel`.
2. Whatever solution we come up with to cache `composable_kernel`, we can also use to cache `rocblas`.

Probably that argument is also invalid to some degree, because  `composable_kernel` is not a runtime dependency of `rocblas`, and applications depend on `rocblas`, not `composable_kernel`.
So I think as long as `rocblas` is cached most users do not suffer from `composable_kernel` not being cached.

Is that right?
EDIT: it's more than 20 min
