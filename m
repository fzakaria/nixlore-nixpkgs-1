From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Handling multiple versions of CUDA libraries in the same closure
Date: Thu, 10 Oct 2024 20:11:31 +0000
Message-ID: <341650.c2405955807@nixpkgs.nixlore.dev>
In-Reply-To: <341650@nixpkgs.nixlore.dev>
References: <341650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341650#issuecomment-2405955807
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also see you opened CUDA issues in 2023. Do you not have any intention to solve them?

This is a tracking issue.

> Normal users don't generally have multiple different generation of CUDA in one program

This is unfortunately more common than one might expect: opencv, pytorch, tensorflow, jax, all have their own fairly narrow and conflicting compatibility constraints wrt CUDA and in general, yet users often have to use several of those in the same environment.

We try to relax their constraints and enforce fixpoints where possible, but on many occasions we do have to mix versions. In these cases the only reasonable thing we could do is run a CI to obtain empirical evidence that mixing doesn't cause problems

> I don't think this problem is a "Hard Problem".

How'd you approach this?
