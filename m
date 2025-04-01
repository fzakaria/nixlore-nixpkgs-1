From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Tue, 01 Apr 2025 15:04:25 +0000
Message-ID: <391319.c2769683196@nixpkgs.nixlore.dev>
In-Reply-To: <391319@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#issuecomment-2769683196
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was surprised to see the binary name "nixmt" still hardcoded in this PR, rather than using `lib.getExe`

Currently we're running `nixfmt` from the PATH; having added it to the PATH via `runtimeInputs` and `makeWrapper`.

Not adding nixfmt to the PATH and instead configuring its absolute path (via `lib.getExe`) is also an option. I think the migration for `runtimePackages` → `runtimeInputs` may be more work, or handle less edge-cases, but I'm open to trying it out if you prefer.
