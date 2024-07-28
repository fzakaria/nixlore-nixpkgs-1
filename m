From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 06:56:47 +0000
Message-ID: <330589.c2254367582@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254367582
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Aleksanaa @inclyc, `nixf-tidy` reports false positives here.

Unused parameters are totally valid in the "build helpers" (or builders) use case, especially combined with the `finalAttrs` pattern.  These unused parameters [serve] as the interface and documentation of the build helper, providing information about the expected parameters to both the Nix interpreter and people reading the Nix expression:

```console
nix-repl> lib.functionArgs emacs.pkgs.melpaBuild
{ buildInputs = true; commit = true; ename = true; files = true; meta = true; nativeBuildInputs = true; packageRequires = true; pname = false; postInstall = true; postUnpack = true; preUnpack = true; propagatedBuildInputs = true; propagatedUserEnvPkgs = true; recipe = true; version = false; }
```

Currently, there are other PRs to teach build helpers the `finalAttrs` pattern, such as [go], [python] and [rust].  There is also a general [PR][general] to ease this transition.  Presumably there will be more of these false positives reported in the future.

[go]: https://github.com/NixOS/nixpkgs/pull/321791
[python]: https://github.com/NixOS/nixpkgs/pull/271387
[rust]: https://github.com/NixOS/nixpkgs/pull/194475
[general]: https://github.com/NixOS/nixpkgs/pull/234651
[serve]: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1567498611
