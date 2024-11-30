From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc-3.2.2 - darwin, but only in CI?
Date: Sat, 30 Nov 2024 15:41:48 +0000
Message-ID: <358328.c2509011880@nixpkgs.nixlore.dev>
In-Reply-To: <358328@nixpkgs.nixlore.dev>
References: <358328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358328#issuecomment-2509011880
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: #359218 gets `fpc` itself building, but I still have to [add the flags](https://github.com/Rhys-T/nur-packages/blob/a3eaac31cc218426cb380cf53b9144d755ee4a4c/pkgs/drl/unwrapped.nix#L73-L77) I mentioned above to `NIX_LDFLAGS` in my own derivation to get `fpc` to work properly there - [otherwise this happens](https://github.com/Rhys-T/nur-packages/actions/runs/12097559299/job/33733058082)[^lix]. (I tried adding the flag used by #359218 instead, but [it somehow got an undefined symbol error for `vfork` on aarch64-darwin](https://github.com/Rhys-T/nur-packages/actions/runs/12093186934/job/33723874271#step:9:1624).)

[^lix]: Apologies for the output from other packages in there - I forgot to turn those off for the test build, and expected them to be cached anyway.
