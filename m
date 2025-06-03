From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Tue, 03 Jun 2025 21:21:37 +0000
Message-ID: <379731.c2937237033@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2937237033
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 379731` Commit: `67c0c8026d3ea568b12b4721955749654d5f3eab`
> ### `x86_64-linux`
> ⏩ 1 package marked as broken and skipped:
> 
> 
> ⏩ 2 packages blacklisted:
> 
> 
> ❌ 2 packages failed to build:
> 
>     * pantheon.elementary-session-settings
> 
>     * planify
> 
> 
> ✅ 189 packages built:
> 
> 
> Error logs: `x86_64-linux`
> pantheon.elementary-session-settings
> 
> Found pkg-config: YES (/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
> Run-time dependency gnome-settings-daemon found: YES 46.0
> Program msgfmt found: YES (/nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgfmt)
> Program msginit found: YES (/nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msginit)
> Program msgmerge found: YES (/nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/msgmerge)
> Program xgettext found: YES (/nix/store/sdqvwr8gc74ms9cgf56yvy409xvl8hsf-gettext-0.22.5/bin/xgettext)
> Configuring pantheon.session using configuration
> Configuring pantheon-wayland.session using configuration
> session/meson.build:39: WARNING: Project does not target a minimum version but uses feature deprecated since '0.56.0': dependency.get_pkgconfig_variable. use dependency.get_variable(pkgconfig : ...) instead
> Program desktop-file-install found: YES (/nix/store/1mklibnd2njax4v6y5dalpsfm6vghsf3-desktop-file-utils-0.28/bin/desktop-file-install)
> Program gnome-keyring-daemon found: YES (/nix/store/52yai7sm486f6qlca2yhf1zfzqx3iil8-gnome-keyring-48.0/bin/gnome-keyring-daemon)
> Program onboard found: YES (/nix/store/bv6vc0y63mfd5nchbdgkyjs3f5sp0c3r-onboard-1.4.1/bin/onboard)
> Program orca found: YES (/nix/store/f5cj43sfas28q93xpcy1k2llz9gl22hv-orca-48.1/bin/orca)
> session/meson.build:75: WARNING: Project does not target a minimum version but uses feature deprecated since '0.55.0': ExternalProgram.path. use ExternalProgram.full_path() instead
> session/meson.build:76: WARNING: Project does not target a minimum version but uses feature deprecated since '0.55.0': ExternalProgram.path. use ExternalProgram.full_path() instead
> session/meson.build:77: WARNING: Project does not target a minimum version but uses feature deprecated since '0.55.0': ExternalProgram.path. use ExternalProgram.full_path() instead
> 
> session/meson.build:97:2: ERROR: File /nix/store/52yai7sm486f6qlca2yhf1zfzqx3iil8-gnome-keyring-48.0/etc/xdg/autostart/gnome-keyring-ssh.desktop does not exist.
> 
> A full log can be found at /build/source/build/meson-logs/meson-log.txt

This is troublesome. We might want to add a parameter to `gnome-keyring` to still allow building with the ssh daemon for packages that still need it (this seems to be a meson issue so I don't think this is something we can control other than providing the right package).

EDIT: We might be able to add a patch to the meson file, as [it just seems to add it to autostart](https://github.com/elementary/session-settings/blob/7f02aa6cad78679da9cd0554ec8478641a954e14/session/meson.build#L82) (which will be completely replaced by gcr_4 as they provide equivalent functionality).
