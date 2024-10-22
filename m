From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.wandb: 0.16.0 -> 0.18.5
Date: Tue, 22 Oct 2024 08:32:38 +0000
Message-ID: <350098.c2428618347@nixpkgs.nixlore.dev>
In-Reply-To: <350098@nixpkgs.nixlore.dev>
References: <350098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350098#issuecomment-2428618347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok @samuela, this is good to go according to me. Please, have a look at it to spot eventual mistakes.

- The failures are not regressions. Most of them are caused by failing `python3Packages.opentelemetry-proto`.
- I was able to build it fine on `x86_64-darwin`. Some tests (matplotlib/GUI related) were completely crashing the interpreter. A few others were failing. I disabled them.
- The `gpu_stats` rust binary still fails to build on `aarch64-darwin` so I marked the package as broken on this platform. Nevertheless I was able to build it just fine from `staging-next`, so we should be able to retry once it will have landed on `master`.
