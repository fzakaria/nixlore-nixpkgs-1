From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 02 Jul 2024 19:36:08 +0000
Message-ID: <323869.c2204203290@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2204203290
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think passing to an _unwrapped_ compiler is going to work very well, because it won't be able to find requisite headers.

I think in the long run there's a need for a different type of wrapping - one for non-"system" targets, like wasm and gpu kernels, that have a fraction of the concerns that cc-wrapper deals with (though at the same time I probably wouldn't want to start writing a new cc-wrapper-alike without any shared code). See how awkward I found it to cook up a custom platform object for `wasm32-unknown-unknown` in https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2187553702

Perhaps cc-wrapper could take a `delegatedTargetCompilers` argument that mapped target names to other compilers.

Still, I do think we should be warning people that "this may not work right" until such time as we have a better solution.
