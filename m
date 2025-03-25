From: "evysgarden" <evysgarden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: recognize `Alt-Left`/`Alt-Right` on more platforms
Date: Tue, 25 Mar 2025 00:32:16 +0000
Message-ID: <391426.c2749729523@nixpkgs.nixlore.dev>
In-Reply-To: <391426@nixpkgs.nixlore.dev>
References: <391426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391426#issuecomment-2749729523
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch results in an error on nixos-24.11 with the lix nixos module

nix log output
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ng2ljlas55wm30b3yriazqabj9p0pnia-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/80jn5n4dvbx01wggsqq04sxdnhyics61-fix-for-home-end-in-tmux.patch
patching file src/editline.c
applying patch /nix/store/qabqcjq9irxx887x1dnj9sk5ci7gxg6i-autoconf-2.72.patch
patching file configure.ac
Hunk #1 succeeded at 83 with fuzz 1 (offset -6 lines).
Hunk #2 succeeded at 94 (offset -6 lines).
applying patch /nix/store/ifc3a9bay8g0p78bcpnkxcm29vp97a0q-alt-left-alt-right-word-navigation.patch
patching file src/editline.c
applying patch /nix/store/qm45krrr5332f0pis8rawn8yqgaqqhkz-editline.patch
patching file src/editline.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file src/editline.c.rej
patching file src/editline.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/editline.c.rej
```

applying following overlay (ignoring the patch) seems to fix it:

```nix
(next: prev: {
  editline = prev.editline.overrideAttrs (oldAttrs: {
    patches = next.lib.lists.take 2 oldAttrs.patches;
  });
})
```
