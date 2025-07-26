From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Sat, 26 Jul 2025 12:05:50 +0000
Message-ID: <382355.c3121710236@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3121710236
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I wasn't aware that that specific test is load-bearing, considering a few hundred others succeed :-)

Glasgow has a policy where `main` always passes all tests, therefore packagers should never disable tests as any failure points to a bug *somewhere*. In this particular case, the `pyproject.toml` also contains:

```
builtin-toolchain = [
  ...
  # Most versions of Yosys and nextpnr work; the minimum versions listed here are known good.
  "yowasp-yosys>=0.31.0.13,!=0.54.*,!=0.55.*",
  "yowasp-nextpnr-ice40>=0.1",
]
```

which indicates incompatibility with Yosys 0.54 and 0.55. (I realize these packages aren't actually used by the Nix derivation but this is the best way to declare incompatibility that I have.)
