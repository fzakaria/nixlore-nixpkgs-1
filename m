From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 22 Jul 2024 02:10:42 +0000
Message-ID: <264126.c2241912503@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2241912503
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, Singular doctest failure is probably a bug in Sage:
```
./result/bin/sage -t --long --randorder=111111 /nix/store/v6r22ncwk52vrll9ymia1sjgcff3kcbq-sage-src-10.3/src/sage/interfaces/singular.py
```
The failures themselves are indicative of being run out of order; I don't know why I'm able to hit this so consistently only when building on my `aarch64-darwin` box; I've never hit this when building from `x86_64-linux`, or when running doctests from sage on either host. I am able to reproduce the error anywhere with `--randorder` though.

I'd like some guidance on what to do here... disable the doctest because it works fine in interactive use? Wait for an upstream patch (this is probably quite involved)? Even though this is not quite resolved, I think it might be beneficial to merge this in as marked broken.
