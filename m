From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Wed, 17 Jul 2024 14:38:07 +0000
Message-ID: <327653.c2233487993@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2233487993
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Do you know if this fixes the weird double‐compilation test race condition, or is that still yet to be diagnosed?

Not yet, but I think Node.js had the same issue that they fixed by limiting Make parallelism: https://github.com/nodejs/node/issues/22006#issuecomment-408697797

We are not using `test-ci` target since _IIRC_ that never worked in Nix sandbox and requires network access, but we should be able to apply the Nix equivalent of the upstream fix, that is, `enableParallelChecking = false`.
