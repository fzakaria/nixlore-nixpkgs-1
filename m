From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: add fhs version
Date: Thu, 27 Mar 2025 15:33:00 +0000
Message-ID: <393260.c2758490492@nixpkgs.nixlore.dev>
In-Reply-To: <393260@nixpkgs.nixlore.dev>
References: <393260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393260#issuecomment-2758490492
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor changes:
- Included a version attribute in `buildFHSEnv`
- Replaced `copilot-language-server` argument name with `package`
- Replaced the reference to the variable`executableName` with `package.meta.mainProgram`, so the `fhs` function only depends on the argument `package`.

I will probably make a new PR and try to include [`testers.testVersion`](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion) instead of `versionCheckHook`, with the hope to catch weird behaviour with the binary as introduced by #391730:

> [!NOTE]
>  This is a check you add to passthru.tests which is mainly run by OfBorg, but not in Hydra. If you want a version check failure to block the build altogether, then [versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) is the tool you’re looking for (and recommended for quick builds). The motivation for adding either of these checks would be
> - Catch dynamic linking errors and such and missing environment variables that should be added by wrapping.
> - Probable protection against accidentally building the wrong version, for example when using an “old” hash in a fixed-output derivation.

And thank you @drupol for reviewing the PR and for the tips!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393260`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- copilot-language-server
- copilot-language-server-fhs
