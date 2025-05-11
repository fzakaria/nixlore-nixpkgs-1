From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Sun, 11 May 2025 23:39:17 +0000
Message-ID: <406283.c2870283547@nixpkgs.nixlore.dev>
In-Reply-To: <406283@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#issuecomment-2870283547
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tackling this version bump!

I'm guessing `typing-extensions` is an input for a lot of packages, because this PR is causing rebuilds for nearly 60k packages (57'758).

Does `typing-extensions` actually need to be bumped for this PR, or is upstream being overly cautions with their dependency range?

If it's the latter, we could avoid bumping it in this PR by relaxing the version requirements, e.g. using [`pythonRelaxDepsHook`](https://nixos.org/manual/nixpkgs/unstable/#using-pythonrelaxdepshook), or manually using [`substituteInPlace`](https://nixos.org/manual/nixpkgs/unstable/#fun-substitute).

```nix
nativeBuildInputs = [
  pythonRelaxDepsHook
];

pythonRelaxDeps = [
  "typing-extensions"
];
```

If we can't avoid bumping it, then this PR will need to target staging or otherwise wait for the python maintainers to bump it.
