From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Sun, 27 Apr 2025 22:08:38 +0000
Message-ID: <400930.c2833662408@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2833662408
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an idea for solving the update "which files to sync" issue: Just *don't bother*.

Let's put the assets into versioned sub-directories, check if there are >1 directories in `~/.local/share/edopro`, and issue a pop-up informing the user of the need to migrate their files - the same way they would if they were manually updating from one version to another and keeping them in separate directories. They'll know best which files they care about (though we could also suggest some commonly-changing things to keep):

![20250427_23h48m59s_grim](https://github.com/user-attachments/assets/10ccbbe1-236a-41b0-9076-f858792ee487)

This way, every version will have its correct base assets, and there shouldn't be any conflicts between them. The pop-up is also just informational, and will not block the user from just ignoring the situation if they wish/need to keep stuff unmigrated and just want to continue to the game.

I don't think this is *optimal*, but it should be easier than keeping track of which files need to match the currently running version for everything to work, and dealing with cross-version breakages.

If you like the idea, I can submit what I have and we can start bikeshedding about any of the phrasing etc. :slightly_smiling_face:

---

DeltaBagooska has cores now, and it loads the aarch64 one from it fine... But I noticed that it can't find the fallback one on aarch64.

```
openat(AT_FDCWD, "/nix/store/vi72hibim6v9lsxjrrqasqr8jw2nmcpx-ocgcore-edopro-41.0.1/lib/libocgcore.aarch64.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "//home/puna/.local/share/edopro/41.0.1//expansions/libocgcore.aarch64.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "//home/puna/.local/share/edopro/41.0.1/./repositories/delta-bagooska/bin/libocgcore.aarch64.so", O_RDONLY|O_CLOEXEC) = 40
```

I'll adjust some stuff to fix this when I have time.
