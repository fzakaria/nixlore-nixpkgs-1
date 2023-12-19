From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-patchelf: add support for __structuredAttrs
Date: Tue, 19 Dec 2023 16:18:38 +0000
Message-ID: <272752.c1863074375@nixpkgs.nixlore.dev>
In-Reply-To: <272752@nixpkgs.nixlore.dev>
References: <272752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272752#issuecomment-1863074375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry no I don't think a VM test is necessary. We can just use a Nix derivation that uses both `__structuredAttrs` and `autoPatchelfHook`.

- Get some binary that needs `autoPatchelfHook`. Probably easiest to just search for an existing package in Nixpkgs. I found `sslmate-agent` to be a good one, since it has a small closure.
- Create `pkgs/test/auto-patchelf-hook` and add a copy of `sslmate-agent`s Nix expression, but remove everything that's not necessary for the test, and add some `installCheckPhase` that verifies that the binary was patched successfully (you can use `patchelf --print...` for this).
- Then create another copy of that expression, but also set `__structuredAttrs = true`.
- Then create a `pkgs/test/auto-patchelf-hook/default.nix` that references both of those tests.
- Finally, include that `default.nix` from `pkgs/test/default.nix` with a `recurseIntoAttrs` like `autoPatchelfHook = recurseIntoAttrs (callPackages ./auto-patchelf-hook { })`
- Make sure both build successfully when you do `nix-build -A tests.autoPatchelfHook` (from the Nixpkgs root), ideally also do a quick check that when you break something intentionally, the check fails.
