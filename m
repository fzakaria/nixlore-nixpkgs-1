From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: patch bugs involving EM_CACHE permissions
Date: Wed, 04 Jun 2025 22:06:39 +0000
Message-ID: <411251.c2941707617@nixpkgs.nixlore.dev>
In-Reply-To: <411251@nixpkgs.nixlore.dev>
References: <411251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411251#issuecomment-2941707617
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm getting this error when trying to build emscripten now:~~

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a3hc4zhcd98ywzk56qghys1ik8khqf7a-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/80901c31fagv1abzwpk7jadwhlqs8xy9-0001-emulate-clang-sysroot-include-logic.patch
patching file emcc.py
Hunk #1 succeeded at 428 (offset 28 lines).
applying patch /nix/store/4xvd8mh4r5k3dydfafyfdvkjip52fb8x-99c6e41154f701e423074e33a4fdaf5eea49d073.patch
patching file test/test_other.py
patching file tools/ports/__init__.py
Hunk #1 succeeded at 161 (offset -1 lines).
patching file tools/ports/sdl2.py
Hunk #1 succeeded at 30 (offset -6 lines).
patching file tools/ports/sdl3.py
Hunk #1 succeeded at 38 (offset -8 lines).
patching file tools/system_libs.py
applying patch /nix/store/bd638zfm7mi304pg0qqf8495ixv18pfa-f4d358d740a238b67a1d6935e71638519d25afa0.patch
patching file test/test_sanity.py
patching file tools/shared.py
Hunk #1 succeeded at 683 (offset -11 lines).
patching file tools/system_libs.py
Hunk #1 succeeded at 2459 (offset 6 lines).
Hunk #2 succeeded at 2496 (offset 6 lines).
applying patch /nix/store/4xvd8mh4r5k3dydfafyfdvkjip52fb8x-99c6e41154f701e423074e33a4fdaf5eea49d073.patch
patching file test/test_other.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file test/test_other.py.rej
patching file tools/ports/__init__.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tools/ports/__init__.py.rej
patching file tools/ports/sdl2.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tools/ports/sdl2.py.rej
patching file tools/ports/sdl3.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tools/ports/sdl3.py.rej
patching file tools/system_libs.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tools/system_libs.py.rej
```

EDIT: Oops whoops I'm guessing this is because I added an overlay to add these patches separately... 😅 ignore me!
