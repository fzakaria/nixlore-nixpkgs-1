From: "okvik" <okvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Sun, 01 Sep 2024 10:21:58 +0000
Message-ID: <322015.c2323272974@nixpkgs.nixlore.dev>
In-Reply-To: <322015@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#issuecomment-2323272974
X-GitHub-Login: okvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I rebased to recent master and tried following your suggestion about `pytest-cov-stub`. However, adding the stub alone failed as follows:

```
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
ERROR: Missing required plugins: pytest-cov
```

Therefore, I kept the patch that removes `pytest-cov` from the `pytest` `required_plugins` in `pyproject.toml`. Browsing the recent treewide cleanup commits related to `pytest-cov-stub` reveals that some packages[1] had the same / similar issue and have also solved it by keeping the manual patch.

[1] https://github.com/NixOS/nixpkgs/pull/336777/commits/ca355f14c813f9e8c326ae952412c770de1373bc#diff-feb97e068fc0499f7759545ca75c664dcdca583ab91a1d251565229247e2503dR91

I tried to resolve this problem also with `pythonRelaxDepsHook`, but it didn't help.
