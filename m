From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 10:33:34 +0000
Message-ID: <268746.c1820650991@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1820650991
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isStatic

Right, I think it's a good idea to replace `false` with `isStatic`. We currently keep the always-static variant around as a cheat to achieve smaller closure for torchWithCuda


> change the default to magma-hip

That's pretty much what I did: `magma-hip = magma.override. ..` is now a no-op

> may break user's configs

Hm. If they've been using magma (instead of magma-cuda) without setting the global config.cudaSupport option, yes.

I think you're right, I'm leaning towards reverting the change in favour of safer backporting

> backport to 23.11

Right, we probably should
