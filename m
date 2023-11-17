From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python/hooks: restore catchConflictHook for python<3.10
Date: Fri, 17 Nov 2023 17:19:37 +0000
Message-ID: <267669.c1816804985@nixpkgs.nixlore.dev>
In-Reply-To: <267669@nixpkgs.nixlore.dev>
References: <267669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267669#issuecomment-1816804985
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and extended the scope for the old hook to include everything up to and including 3.9.

This is because the importlib.metadata module in that version is lacking.
```
pythonCatchConflictsPhase
Traceback (most recent call last):
  File "/nix/store/qzdnf36li7zrnr95dhpc1w1i61ifw4s6-catch_conflicts.py", line 15, in <module>
    packages[dist._normalized_name].append(
AttributeError: 'PathDistribution' object has no attribute '_normalized_name'
