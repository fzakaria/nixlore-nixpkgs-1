From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] cuda-modules: fixed output derivations and new modules
Date: Fri, 24 May 2024 05:12:09 +0000
Message-ID: <306172.c2128537111@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172#issuecomment-2128537111
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/306172/commits/a6ab7c8fb17f645aa4d0d555a0f0d5a65a46bc7c I applied `recurseIntoAttrs` to all the CUDA package sets to verify that it did cause `nixpkgs-review` to build all of them.

But in doing that, I saw and caught a number of different bugs/breakages. That made me think -- maybe we should have `recurseIntoAttrs` on all of them?

Some initial thoughts:

Pros:

- Find breakages we wouldn't otherwise see

Cons:

- Many, many more packages to evaluate and large binaries to add to the store (though binary caches can help here).
