From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 09:14:07 +0000
Message-ID: <268746.c1820517722@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1820517722
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to change any interfaces in this PR, only the defaults in such a way as to make `(import nixpkgs { config.rocmSupport = true}).torch` not fail. Moving `magma = magma-cuda-static` and `magma = magma-hip` to `torch/default.nix` was more or less necessary, assuming we want to keep `torchWithCuda` and `torchWithRocm` (I do, because they've been part of the public interface). We could simplify the expression by making `static = true` the default for `magma`, but I haven't looked at what would be the consequences of that

Making `(import nixpkgs { }).magma` evaluate into `magmaRocm` instead of the exception was arbitrary, and in fact maybe the error was reasonable: you could interpret it as a prompt to look at the other attributes, `magma-hip` and `magma-cuda{,-static}`. So which one do you prefer?
