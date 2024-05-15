From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re-consider default icon theme in Xfce
Date: Wed, 15 May 2024 16:15:51 +0000
Message-ID: <311987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311987
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I was watching the adwaita-icon-theme drama for two weeks...

- [adwaita-icon-theme#288](https://gitlab.gnome.org/GNOME/adwaita-icon-theme/-/issues/288) reported that adwaita-icon-theme is not FDO-compatible (though I don't think this is still the case with a-i-t inheritance?).
- [xfce4-settings!125](https://gitlab.xfce.org/xfce/xfce4-settings/-/merge_requests/125) discouraged using adwaita-icon-theme.
- [adwaita-icon-theme!71](https://gitlab.gnome.org/GNOME/adwaita-icon-theme/-/merge_requests/71) and [adwaita-icon-theme-legacy@`d9316324`](https://gitlab.gnome.org/jimmac/adwaita-icon-theme-legacy/-/commit/d9316324fdecb51ecbda588fed8c1bb7c6a75335) marked both themes `Hidden=true` (#316416)
 
The icon theme topic is once brought up in both [#xfce-dev](https://matrix.to/#/!lhGQfSoqXljRjKiRMt:matrix.org/$--eynFi7IWUvXvs32Ivhsf0nk4BonDVDePSlQBvJDiU?via=matrix.org&via=tarricone.org&via=tchncs.de) and [#gnome-hackers](https://matrix.to/#/!DFxCKzUpzBjtSORjyb:matrix.org/$JEPgJS1WiezgpKxQuKCIbx3EBd6N_hhKALsBnWbucr4?via=gnome.org&via=matrix.org&via=fedora.im), if I read it correctly Xfce devs [suggest](https://matrix.to/#/!lhGQfSoqXljRjKiRMt:matrix.org/$gO5_6tofm4qJpqFBYqreoiBt0FcJYoi3rPSoFsRAPM8?via=matrix.org&via=tarricone.org&via=tchncs.de) that "It's up to the distros to choose which icon-theme to use as default".

So it looks like that we will need to make the decision. Here are some other distros for reference:

- Debian: [Tango](https://salsa.debian.org/xfce-team/desktop/xfce4-settings/-/blob/debian/master/debian/patches/01_use-tango-icon-theme.patch?ref_type=heads)
- Xubuntu: [elementary-xfce-dark](https://git.launchpad.net/ubuntu/+source/xfce4-settings/tree/debian/patches/xubuntu_vanilla-session-themes.patch)
- Arch: [elementary](https://gitlab.archlinux.org/archlinux/packaging/packages/xfce4-settings/-/blob/main/default-xsettings-xml.patch?ref_type=heads)
- Fedora: [Adwaita](https://src.fedoraproject.org/rpms/xfce4-settings/blob/rawhide/f/xfce4-settings-4.18-fedora.patch)
- Gentoo: (patched nothing)

Of course I assume ~~as a non-beginner-friendly distro~~ you all should know how to install some custom icon themes so another choice is to simply wait longer :shrug: 

cc adwaita-icon-theme and Xfce maintainers @jtojnar @romildo @muscaln

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311987
