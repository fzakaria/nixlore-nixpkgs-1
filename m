From: "kingfirewxm" <kingfirewxm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Tue, 20 Oct 2026 09:09:46 +0000
Message-ID: <292632.c6287527345@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-6287527345
X-GitHub-Login: kingfirewxm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kickoff search (the "Applications" KRunner runner inside plasmashell) keeps missing apps installed by `nixos-rebuild switch`, even though they show up in Kickoff's category list. Restarting plasmashell fixes it. I tracked this down and reproduced it on Plasma 6.7.5 / KF 6.30.

**Cause**

1. `rebuildSycoca` deletes `~/.cache/ksycoca6_*` on every activation. plasmashell has one `KSycoca` instance per thread, and instances in threads that don't listen for changes keep the old database mmapped. So the deleted inode stays alive and inotify never delivers `IN_DELETE_SELF`. KDirWatch only gets `IN_ATTRIB`; its rescan sees the path is gone and starts watching the parent directory, but the old watch descriptor stays in place (`e->wd >= 0`). When the database is recreated, `KDirWatchPrivate::slotRescan()` only re-adds the watch `if (entry->wd < 0)`, so the new file goes unwatched.
   - The first deletion after login is still noticed (that's what `handle-sycoca-deletion.patch` catches). From the second activation on, no thread in plasmashell receives `databaseChanged`.
   - `/proc/<plasmashell pid>/fdinfo/*` shows this: the inotify watches stay on the inode deleted by the first `rm`.
2. The Kickoff list still updates, because the main thread finds the file missing, rebuilds it in-process, and `buildSycoca()` emits `databaseChanged` in that same thread. The services runner (`runners/services/servicerunner.cpp`) caches its service list and only refreshes on `databaseChanged`. When its thread sees that the file has changed, `KSycoca::ensureCacheValid()` just calls `closeDatabase()` and emits nothing, so the runner keeps the stale list until plasmashell restarts.

Other distros don't hit this, because kbuildsycoca replaces the file atomically (QSaveFile). The path never disappears, so KDirWatch notices the inode change and re-arms the watch. The relevant code is unchanged in Plasma 6.8.0 and in current kcoreaddons/kservice master.

**Reproduce** (fresh plasmashell; search once in Kickoff first so the runner is loaded):
```sh
apps=~/.local/share/applications
# keep the directory mtime, like in the store; Exec must differ per entry since the runner dedups by Exec
add() { m=$(stat -c %Y $apps); printf '[Desktop Entry]\nType=Application\nName=%s\nExec=true %s\n' $1 $1 > $apps/$1.desktop; touch -d @$m $apps; }
add SycocaTest3; rm -f ~/.cache/ksycoca6_*   # search finds SycocaTest3
add SycocaTest4; rm -f ~/.cache/ksycoca6_*   # SycocaTest4 shows up in the menu, but search doesn't find it
```
**Workaround** (no rebuilds)

Instead of deleting the database, atomically replace it with one whose version header is 0. `checkVersion()` treats it as an outdated-format database (the normal path after a KF upgrade), so each process does a full, non-incremental rebuild. The effect is the same as the `rm`, but the path never goes away:
```nix
system.userActivationScripts.rebuildSycoca = lib.mkForce ''
  for f in "''${XDG_CACHE_HOME:-$HOME/.cache}"/ksycoca*_*=; do
    [ -f "$f" ] || continue
    printf '\0\0\0\0' > "$f.invalidate" && mv -f "$f.invalidate" "$f"
  done
'';
```
With this, two invalidations in a row both reached the runner, and the watches followed the new inode each time. If the watches are already stuck in the current session, it takes one plasmashell restart or re-login before this helps. The `nixos-rebuild-sycoca` user service can keep the `rm`, since plasmashell isn't running yet at that point.

Disclosure: I investigated this and drafted this comment with an LLM-based assistant (pi coding agent, Claude Opus 5.5). I reviewed it and reproduced the behaviour on my machine.
