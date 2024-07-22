From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: 7.2.1 -> 7.2.3
Date: Mon, 22 Jul 2024 15:30:43 +0000
Message-ID: <328437.c2243244711@nixpkgs.nixlore.dev>
In-Reply-To: <328437@nixpkgs.nixlore.dev>
References: <328437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328437#issuecomment-2243244711
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should be merged yet - the package builds, but the output of `recyclarr --version` is 7.0.0 which is causing the version check in passthru.tests to fail. This looks to be an upstream problem, as I've downloaded a prebuilt binary which also reports its version as `7.0.0` despite being tagged as `7.1.1`. 

I'd also like to switch this package to being built from source, rather than packaging a binary built by upstream. That change is in https://github.com/NixOS/nixpkgs/pull/259609
