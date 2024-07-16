From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: `testVersion` -> `versionCheckHook` where applicable
Date: Tue, 16 Jul 2024 02:27:58 +0000
Message-ID: <327517.c2229881878@nixpkgs.nixlore.dev>
In-Reply-To: <327517@nixpkgs.nixlore.dev>
References: <327517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327517#issuecomment-2229881878
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues I see:
* This gets executed in the build environment rather than a separate test eevironment.
* This basically breaks cross-compilation unless you also have binfmt set up, which in turn further restricts the platforms these packages can be built on (and you have to deal with emulation, which presumably you wanted to avoid in the first place if you were cross-compiling...)

And to respond to the "pro" list:

> * Simplify expressions

Simplification shouldn't introduce incorrect designs

> * Reduce (some) repition/workarounds

Unclear

> * Improve automated testing by making these checks a requirement to  build

Probably the only benefit, except r-ryantm and ofborg already build the tests anyway.

> * Maintain consistency between which of these version check
>   implementations are used across pkgs/by-name

We should consistently use `testVersion` imo

> * Provide more real-world examples of this newly added hook

Not really a "pro"

> * Avoid https://github.com/NixOS/nixpkgs/issues/312345 in many places

Those builders should be fixed instead
