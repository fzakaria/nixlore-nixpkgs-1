From: "gmodena" <gmodena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Sun, 16 Feb 2025 23:16:49 +0000
Message-ID: <365726.c2661671136@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2661671136
X-GitHub-Login: gmodena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I should have probably mentioned earlier that I'm using KDE (currently 6.2.5) as my desktop environment instead of Gnome.

Do you have `org.gnome.Sdk` flatpaks installed? I'd assume so, if you manage to `flatpak run com.github.tchx84.Flatseal`. FWIWI if flatpak terminates with `+++ exited with 1 +++` instead of a segfault, this might hint to a different issue.


Going back to the original segfault; I created a nixos-unstable VM (Gnome based) and I can replicate the issue with `sweethome3d.application` installed.
```
$ flatpak --version
Flatpak 1.16.0
```

This is what `strace` reports just before the core dump:
```bash
newfstatat(AT_FDCWD, "/run/current-system/sw/share/icons/hicolor/48x48/apps/sweethome3d-application.png", {st_mode=S_IFLNK|0777, st_size=130, ...}, AT_SYMLINK_NOFOLLOW) = 0
readlink("/run", 0x7ffe5fcb8970, 1023)  = -1 EINVAL (Invalid argument)
readlink("/run/current-system", "/nix/store/z25fc6xz76snwagxscr85"..., 1023) = 85
readlink("/nix", 0x7ffe5fcb8970, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/z25fc6xz76snwagxscr856s0pwy47fis-nixos-system-nixos-25.05.20250215.8bb3716", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/z25fc6xz76snwagxscr856s0pwy47fis-nixos-system-nixos-25.05.20250215.8bb3716/sw", "/nix/store/5g75dzwczdw18s5afh9bz"..., 1023) = 55
readlink("/nix", 0x7ffe5fcb8970, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path/share", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path/share/icons", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path/share/icons/hicolor", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path/share/icons/hicolor/48x48", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path/share/icons/hicolor/48x48/apps", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/5g75dzwczdw18s5afh9bzghw21g7h944-system-path/share/icons/hicolor/48x48/apps/sweethome3d-application.png", "/nix/store/0zjmbrzla5846rmd2dzih"..., 1023) = 130
readlink("/nix", 0x7ffe5fcb8970, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor/48x48", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor/48x48/apps", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor/48x48/apps/sweethome3d-application.png", "/nix/store/db45y6m8lmqzs213hd90a"..., 1023) = 68
readlink("/nix", 0x7ffe5fcb8970, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/db45y6m8lmqzs213hd90a0kihsrzpn73-SweetHome3DIcon48x48.png", 0x7ffe5fcb8970, 1023) = -1 EINVAL (Invalid argument)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)
```
Looks like a null pointer deref (`SEGV_MAPERR` with a NULL address)) at - or around - the sweethome3d icon path (`/nix/store/db45y6m8lmqzs213hd90a0kihsrzpn73-SweetHome3DIcon48x48.png`).

This is the call stack at segfault reported by gdb:
```
#0  0x00000000004e3173 in get_nix_closure ()
#1  0x00000000004e3121 in get_nix_closure ()
#2  0x00000000004e3121 in get_nix_closure ()
#3  0x00000000004e3121 in get_nix_closure ()
#4  0x00000000004e3121 in get_nix_closure ()
#5  0x00000000004e31fb in add_nix_store_symlink_targets ()
#6  0x00000000004eb63f in flatpak_run_app ()
#7  0x0000000000459638 in flatpak_builtin_run ()
#8  0x000000000041c95b in main ()
```

Now that I can repro, I will try to dig a bit more into this.
