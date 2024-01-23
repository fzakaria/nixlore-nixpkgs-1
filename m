From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 23 Jan 2024 00:02:42 +0000
Message-ID: <282184.c1905050850@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1905050850
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! Well I guess we have a (rough) commit window now to bisect on.
> 
> Btw, I'm curious: does `python3Packages.jaxlib-bin` work any better for you on master? We don't have a CUDA alias for that one, so you'll need to set `config.cudaSupport = true`

Let me try that. My understanding is that 

1. `jaxlib-bin` is about downloading the pre-built binary (wheel) and patch it, while
2. `jaxlibWithCuda` is about spinning up `bazel` to build the wheel by ourselves

And for end users of `jaxlib`, they should behave pretty much the same. Is my understanding correct? Thanks!
