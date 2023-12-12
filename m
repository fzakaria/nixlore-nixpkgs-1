From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Tue, 12 Dec 2023 16:11:38 +0000
Message-ID: <267247.c1852350302@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1852350302
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh. Thanks for noticing @SomeoneSerge. Maybe the guard `isJetsonBuild` at _usage site_ of `autoAddCudaCompatRunpathHook` isn't enough, and something tries to evaluate `cudaPackages.cuda_compat` when it should not?
