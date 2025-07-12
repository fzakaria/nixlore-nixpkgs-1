From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: 1.5.8 -> 2.1.0
Date: Sat, 12 Jul 2025 11:05:54 +0000
Message-ID: <382599.r3012942361@nixpkgs.nixlore.dev>
In-Reply-To: <382599@nixpkgs.nixlore.dev>
References: <382599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382599#pullrequestreview-3012942361
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why do we need a separate package? Can't we just split the `mamba-cpp` package into separate outputs and consume its `bin` output when we want to use `/bin/mamba`?

I'd say:
- Split the `mamba-cpp` package into outputs
- (If needed: create the micromamba symlink in the mamba-cpp bin output)
- Make `micromamba` an alias for `mamba-cpp.bin`
