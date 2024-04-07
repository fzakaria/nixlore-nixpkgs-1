From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Sun, 07 Apr 2024 22:50:42 +0000
Message-ID: <301180.c2041634045@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2041634045
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you verified that this doesn’t introduce extra stuff to any of the split component outputs

Well `grep` in a current revision of nixpkgs doesn't show any matches in bash scripts, so I think it's very probably that it can't. But no, I did not manually compare the outputs. Would you like me to?

> which maybe should be refactored? I don’t see the need for why this attribute should exist. (Or at the least, I suspect the condition in that function could be simplified.)

I guess `pkg.outputSpecified or false` would be more readable. I hope that's valid in nix 2.13 too 🙃 .

Speaking of refactoring, I think `getOutput = output: pkg: assert (!(pkg.outputSpecified or false)) || pkg.outputName == output; pkg.${output} or pkg.out or pkg` would've made more sense than just ignoring `output`. This way we'd have noticed the saxpy regression early on
