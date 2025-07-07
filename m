From: "complexspaces" <complexspaces@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Mon, 07 Jul 2025 01:19:37 +0000
Message-ID: <422792.c3043225285@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3043225285
X-GitHub-Login: complexspaces
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, I'm a 1P employee, and the internal/external clipboard maintainer/expert. I saw this and figured it would be useful to share some info to help with maintenance here that's not NixOS specific (I don't use it):

> No point in passing --enable-wayland-ime=true, which requires GTK4 but 1Password ships linking only against GTK3.

1Password's Linux app doesn't explicitly link against any version of GTK. This comes solely from whatever version of Electron the app is currently built with. There's currently an [Electron bug](https://github.com/electron/electron/issues/46538) preventing us (and many others) from letting Chromium automatically pick GTK4 when possible, but IIRC the app should be using GTK4 compatible Electron otherwise. Assuming the flag has no effect otherwise and won't cause its own issues, I'd recommend passing it so that whenever an Electron update removes the problem, NixOS users get the functionality faster.

> Even though latest 1Password Beta mentions addition of [secure clipboard support for Wayland environments.](https://releases.1password.com/linux/beta/#1password-for-linux-8.11.0-25), with --ozone-platform-hint=auto clipboard access from 1Password (stable) channel worked for me since Feb 2024, using 1Password 8.10.24 (released Jan 23, 2024).

For future reference, and transparency into the app's clipboard support, 1Password for Linux uses [the `arboard` Rust crate]( https://github.com/1Password/arboard) for everything so its platform support documentation is the Linux app's too. @rawkode covered the rest in https://github.com/NixOS/nixpkgs/issues/422068#issuecomment-3040392750.

The PR to move Wayland data off-disk has no functionality impact around copy/paste support, it just made us comfortable enabling `arboard`'s Wayland support at all (it was disabled prior to this beta). Nothing feature-wise changed, which brings me to my next point:

> I'm using vanilla Gnome (with Mutter), only enabling NIXOS_OZONE_WL.

Per [arboard's semi-recent Linux backend documentation](https://github.com/1Password/arboard?tab=readme-ov-file#backend-support), your Wayland compositor must support one of the listed `data-control` protocols. GNOME (Mutter) supports neither of these, and have stated on their GitLab they have no interest in doing so. However many other Wayland compositors do. My personal recommendation is to continue running XWayland so a X11 clipboard is accessible. 

I imagine the reason it has been working for you is because of XWayland running on the system. Even if the main app/Electron is going through Ozone (ie the toplevel, so `xeyes` wouldn't show anything either), `arboard` does its own dynamic lookup of an X11 or Wayland socket independent of the connection the GUI has made. If the `wayland-data-control` crate feature is enabled it will prefer Wayland but fallback to X11 if it doesn't detect the supported features.
