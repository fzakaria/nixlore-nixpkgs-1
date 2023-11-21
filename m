From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 10:05:06 +0000
Message-ID: <268746.c1820596216@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1820596216
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>assuming we want to keep torchWithCuda and torchWithRocm (I do, because they've been part of the public interface)

We have to, otherwise hydra won't cache the two variants.

>We could simplify the expression by making static = true the default for magma, but I haven't looked at what would be the consequences of that

I don't think that should be done in this PR. Like you said, that may lead to unforeseen consequences and it's a (to me) mass rebuild. For that matter, shouldn't ``static`` be locked behind ``(!stdenv.hostPlatform.isStatic)`` -- we should be defaulting to shared builds.

>Making (import nixpkgs { }).magma evaluate into magmaRocm instead of the exception was arbitrary, and in fact maybe the error was reasonable: you could interpret it as a prompt to look at the other attributes, magma-hip and magma-cuda{,-static}. So which one do you prefer?

We should always default to free (cached) derivations IMO.
On the other hand, ROCm support isn't a default for magma... which may break user's configs.
We have two options.
1. Keep the default as ``magma-cuda(-static?)``
2. Change the default to ``magma-hip`` and add a release note indicating that the magma default has changed.

We should also backport this to ``23.11`` if it's not in time for the branch-off.
