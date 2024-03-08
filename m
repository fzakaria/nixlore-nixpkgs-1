From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 08 Mar 2024 13:53:00 +0000
Message-ID: <281576.c1985734821@nixpkgs.nixlore.dev>
In-Reply-To: <281576@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#issuecomment-1985734821
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yannham sorry for silence; let's fix eval errors and merge.

How I see the subsequent maintenance is that I'm skeptical about how composable the call-a-function style of `autoFixElfFiles` (say we have multiple `autoFixElfFiles` users in the same derivation) is going to be, and I'm also concerned much stat (and real io, depending on the hooks) noise we're generating, but the effect this code has on the final output is correct -> by merging this we establish a baseline (for the `cuda_compat` stuff) that we can compare against later when/if refactoring
