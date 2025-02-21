From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running flatpak applications on NixOS crashes with segmentation fault
Date: Fri, 21 Feb 2025 07:31:04 +0000
Message-ID: <365726.c2673792018@nixpkgs.nixlore.dev>
In-Reply-To: <365726@nixpkgs.nixlore.dev>
References: <365726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365726#issuecomment-2673792018
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have `org.gnome.Sdk` flatpaks installed? I'd assume so, if you manage to `flatpak run com.github.tchx84.Flatseal`. FWIWI if flatpak terminates with `+++ exited with 1 +++` instead of a segfault, this might hint to a different issue.

Ah, I didn't recognize the error meant it wanted the `org.gnome.Sdk` installed as a Flatpak. 

I can confirm getting a similar `strace` after installing `org.gnome.Sdk` Flatpak at the system level, re-installing `sweethome3d.application`  through my flake,  and running `env -i PATH="$PATH" strace flatpak run --command=sh --devel com.github.tchx84.Flatseal`. 

```bash
newfstatat(AT_FDCWD, "/run/current-system/sw/share/icons/hicolor/32x32/apps/sweethome3d-application.png", {st_mode=S_IFLNK|0777, st_size=130, ...}, AT_SYMLINK_NOFOLLOW) = 0
readlink("/run", 0x7ffc3b5f2990, 1023)  = -1 EINVAL (Invalid argument)
readlink("/run/current-system", "/nix/store/m4ffw3vj85anzqs7sxfq7"..., 1023) = 85
readlink("/nix", 0x7ffc3b5f2990, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/m4ffw3vj85anzqs7sxfq72my8s560psq-nixos-system-nixos-25.05.20250216.d74a233", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/m4ffw3vj85anzqs7sxfq72my8s560psq-nixos-system-nixos-25.05.20250216.d74a233/sw", "/nix/store/nlld31nli59khbbcghmgy"..., 1023) = 55
readlink("/nix", 0x7ffc3b5f2990, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path/share", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path/share/icons", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path/share/icons/hicolor", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path/share/icons/hicolor/32x32", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path/share/icons/hicolor/32x32/apps", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/nlld31nli59khbbcghmgy9bfc34x9623-system-path/share/icons/hicolor/32x32/apps/sweethome3d-application.png", "/nix/store/0zjmbrzla5846rmd2dzih"..., 1023) = 130
readlink("/nix", 0x7ffc3b5f2990, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor/32x32", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor/32x32/apps", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/0zjmbrzla5846rmd2dzih8awqwqsf38p-sweethome3d-application-7.5/share/icons/hicolor/32x32/apps/sweethome3d-application.png", "/nix/store/v0msm3p3s68v9skbi63cw"..., 1023) = 68
readlink("/nix", 0x7ffc3b5f2990, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/v0msm3p3s68v9skbi63cw5dym48s244x-SweetHome3DIcon32x32.png", 0x7ffc3b5f2990, 1023) = -1 EINVAL (Invalid argument)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
+++ killed by SIGSEGV (core dumped) +++
Segmentation fault (core dumped)
```
