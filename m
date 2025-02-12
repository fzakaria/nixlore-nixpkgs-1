From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Wed, 12 Feb 2025 09:05:10 +0000
Message-ID: <381342.c2653058931@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2653058931
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to provide some insights why we think using `nix-unit` is better than using the current `lib/tests/modules.sh`
And better than `lib.runTest`

- much faster (estimate some factor ~100).
- allows to load the test for debugging into the `nix repl` as it is just an attribute set.
- allows to organize tests in nested attribute sets.
- Allows to also assert on the error type not only the message.
- Expressions don't need to be matched as string.

Those and further benefits can also be found on the project page: https://github.com/nix-community/nix-unit
