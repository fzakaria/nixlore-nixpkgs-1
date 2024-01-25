From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 18:14:20 +0000
Message-ID: <282184.c1910740693@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910740693
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is clear? ... What is still unclear?
> 
> I still don't understand (and haven't got around to verify myself) whether `jaxlib` is functional, and why do we keep focusing on `jaxlib-bin` instead?

`jaxlib` is not functional, which is the original report of this issue:
- `jaxlib` can be built
- However, the built `jaxlib` (more specifically, `jaxlibWithCuda`), was not able to work with CUDA.
- It seems that the problem is `jaxlibWithCuda` is actually not "withCuda". There might be some flags to be set during bazel build, but I was not able to find the reason.

We then turn to `jaxlib-bin` as an alternative because we need a working `jaxlib` at this moment. Turns out that `jaxlib-bin` has a different issue, but is easier to fix.
