From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.32.6 -> 0.32.7
Date: Tue, 03 Dec 2024 00:29:02 +0000
Message-ID: <360993.c2513267160@nixpkgs.nixlore.dev>
In-Reply-To: <360993@nixpkgs.nixlore.dev>
References: <360993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360993#issuecomment-2513267160
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/GrahamcOfBorg/547f9785df93278e79dae1c1ac70f2d4

```
ACTUAL:
$ nix-instantiate -E 'import ./default.nix { modules = [ ./lazy-attrsWith.nix ];}' -A 'options.mergedLazyLazy.type.functor.wrapped' --eval-only --json
trace: evaluation warning: The deprecated `type.functor.wrapped` attribute of the option `mergedLazyLazy` is accessed, use `type.nestedTypes.elemType` instead.

error: while evaluating 'wrappedDeprecationMessage' at /build/lib/types.nix:652:37, called from /build/lib/modules.nix:760:27:
while evaluating anonymous function at /build/lib/trivial.nix:764:14, called from /build/lib/types.nix:652:46:
evaluation aborted with the following error message: 'NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.'
EXPECTED: error matching 'The deprecated `type.functor.wrapped` attribute of the option `mergedLazyLazy` is accessed, use `nestedTypes.elemType` instead.'
TEST FAILED at lib/tests/modules.sh:396
```

Is this related to https://github.com/NixOS/nixpkgs/pull/354738?
