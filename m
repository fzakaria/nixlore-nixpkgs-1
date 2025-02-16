From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: fix `checkPhase` on case-insensitive filesystems
Date: Sun, 16 Feb 2025 00:15:18 +0000
Message-ID: <380774.c2661158576@nixpkgs.nixlore.dev>
In-Reply-To: <380774@nixpkgs.nixlore.dev>
References: <380774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380774#issuecomment-2661158576
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `fetchpatch` won't work with the upstream patch as-is. `fetchFromGitHub` downloads the repo with case-sensitive files included, so the case hack will be used before `patchPhase`:

```
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/6dddc47smy7njj7nrcmf16j4qa2mr4q7-195b52284ab442794d41073bb59261d0d109b317.patch
patching file test/results/E621.py
can't find file to patch at input line 31
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/test/results/e621.py
|+++ b/test/results/e621.py
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
```

I think we'll need to wait for a new release from upstream that includes the fix.
