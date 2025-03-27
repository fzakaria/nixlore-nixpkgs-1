From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: improve Package setup hooks
Date: Thu, 27 Mar 2025 08:52:48 +0000
Message-ID: <393496.c2757226658@nixpkgs.nixlore.dev>
In-Reply-To: <393496@nixpkgs.nixlore.dev>
References: <393496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393496#issuecomment-2757226658
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it would have never occurred to me that I can just use it right from <nixpkgs> (because it's not a package, right?).

Actually, the hook is a package and its builder is `makeSetupHook`. It could have been in `pkgs/by-name` (like some others) but I choose to add it to `pkgs/build-support/setup-hooks/` which is where all the other setup hooks were.

Many builders (all of them) are using `stdenv.mkDerivation` so, they will inherit from it.

Writing the PR https://github.com/NixOS/nixpkgs/pull/370869 was something new for me, and it was not easy because the document on how to properly write a setup hook is clearly missing. I noticed many different ways of writing them and I decided to pick one of them.

Feel free to let me know how we could improve the documentation and we can work on that.
