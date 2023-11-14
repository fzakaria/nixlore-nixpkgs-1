From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gex: 0.6.3. -> 0.6.4
Date: Tue, 14 Nov 2023 19:30:24 +0000
Message-ID: <267275.c1811061192@nixpkgs.nixlore.dev>
In-Reply-To: <267275@nixpkgs.nixlore.dev>
References: <267275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267275#issuecomment-1811061192
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @evanrichter Btw do we need still `libgit2_1_6` in the `builtinputs`. It seems that we use the `libgit` from cargo with an higher version.

hm, it does build and run without this input. But I think this means that libgit2-sys has decided to use it's own copy of libgit2 sources. I updated the derivation to force libgit2-sys to use the system (nixpkgs) copy of libgit2 using an environment variable. I verified that the build.rs script fails now when libgit2 is not provided.

also libgit2_1_6 is now a too old version, so I bumped it to libgit2 (1.7.1 currently)
