From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 13:15:59 +0000
Message-ID: <282034.c1903985859@nixpkgs.nixlore.dev>
In-Reply-To: <282034@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#issuecomment-1903985859
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know much about PMIx, but if I understand this correctly, it's a client-server system. Is this PR to reduce the client-side closure-size? For use in containers?
> 
> As @SomeoneSerge pointed out, the changes you make (remove-references-to, substituteInPlace) may break things in future updates, so I wonder if there are alternatives.
> 
> Is it an alternative to create a second PMIx package, instead, from which the heavy dependencies are removed? I think there exist examples in nixpkgs (see -minimal packages, or *-light).

The main motivation is to reduce the size of the runtime closure by removing the depencies to `-dev` outputs that are only needed at build time. This PR removes the dependencies of the runtime closure pointing to gcc (and other build time dependencies). 
Ideally, a package's runtime closure should never depend on `dev` outputs or gcc. In most cases this is resolved automatically, but for the mpi ecosystem (and pmix) this is not the case. The two main reasons are the mpi/pmix compiler wrappers and the hardcoded configure parameters.
The -minimal/-light variants you mention reduce the closure size by reducing the feature set (and thus the number of dependencies) and thus serve a different purpose.

Regarding the concern of upstream changes: this will either result in a build failure or worst case scenario, a runtime failure, which the slurm test will catch.
This change adds of course more complexity to the nix expression, which is not very nice. However, this is a trade-off, complexity vs. runtime closure size.
