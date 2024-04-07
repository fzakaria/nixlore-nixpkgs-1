From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Sun, 07 Apr 2024 22:32:50 +0000
Message-ID: <301180.c2041629986@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2041629986
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could have sworn this was something necessitated by our use of multiple outputs due to the `multiple-outputs.sh` setup hook but I can’t find that any more.

The only relevant reference I’ve seen so far is https://github.com/NixOS/nixpkgs/blob/274e6aa01f2c2266e1cd8debdb82863cd83e2ff7/lib/attrsets.nix#L1763, which maybe should  be refactored? I don’t see the need for why this attribute should exist. (Or at the least, I suspect the condition in that function could be simplified.)

@SomeoneSerge have you verified that this doesn’t introduce extra stuff to any of the split component outputs? So long as it still works and the outputs and closures of consumers are as expected, I’m fine with this change.
