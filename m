From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: fix ERROR: noBrokenSymlink
Date: Sat, 08 Feb 2025 21:28:53 +0000
Message-ID: <380464.c2645950378@nixpkgs.nixlore.dev>
In-Reply-To: <380464@nixpkgs.nixlore.dev>
References: <380464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380464#issuecomment-2645950378
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also reproduce the error on my machine, maybe we could find out the reason.

Full log:
```log
nordic> Running phase: fixupPhase
nordic> shrinking RPATHs of ELF executables and libraries in /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25
nordic> checking for references to /build/ in /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25...
nordic> patching script interpreter paths in /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25
nordic> shrinking RPATHs of ELF executables and libraries in /nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstable-2024-06-25-sddm
nordic> checking for references to /build/ in /nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstable-2024-06-25-sddm...
nordic> patching script interpreter paths in /nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstable-2024-06-25-sddm
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/16/library-podcast.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/devices/network-wireless.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/16/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/22/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/32/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/16/library-podcast.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/devices/network-wireless.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/16/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/22/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/32/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/16/library-podcast.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/devices/network-wireless.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/16/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/22/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/32/mail-sent.svg points to a missing target /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/actions/mail-send.svg
nordic> ERROR: noBrokenSymlinks: found 12 dangling symlinks and 0 reflexive symlinks
```
