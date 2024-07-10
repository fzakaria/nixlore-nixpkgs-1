From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Wed, 10 Jul 2024 16:21:43 +0000
Message-ID: <324672.c2220957579@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2220957579
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these build failures aren't surprising:
> cupy failing to build is not surprising, as noted above, this depends on the new version of cutensor https://github.com/NixOS/nixpkgs/pull/324674.

and

> nixpkgs-review will still fail to build cupy and possibly revdeps like chainer, if you're sceptical of this PR, it might make sense to merge the cutensor fix first.

and noted above, vllm is broken for other reasons (package version hardcodes, lack of cudaPackages.backendStdenv) too.

EDIT: happy to create a new PR with the cutensor fix bundled so they can be tested together if that would make things easier
