From: "CoderThomasB" <CoderThomasB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `turtle` pkg's nautilus integration does not work on NixOS inside a nix-shell
Date: Sat, 15 Jun 2024 02:08:11 +0000
Message-ID: <319958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319958
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`turtle`'s main feature is to add additional functionality to the gnome file explorer, nautilus, via extra icons and context menus when using nautilus to navigate inside a git repository; but when running nautilus from within a `nix-shell` on NixOS with turtle installed, that functionality does not seam to be working.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Run `nix-shell -p turtle -p gnome.nautilus`
2. Run `nautilus -q` to kill any already running instances of nautilus.
3. Run `nautilus`
4. Navigate into a directory containing `.git`
5. Observe that no additional icons, information, or context actions have been added to nautilus, as shown in the below screenshot from the `turtle` gnome GitLab.

### Expected behaviour
When the `turtle` package is installed from either `nix-shell` or `environment.systemPackages` it's integration with nautilus functions.

Screenshot from the gnome GitLab showing nautilus with extra icons representing a file's git status:
![Screenshot from the gnome GitLab showing nautilus with extra icons representing a file's git status](https://gitlab.gnome.org/philippun1/turtle/-/raw/main/img/emblems.png)

### Screenshots
A screenshot of nautilus shows a `.git` folder, but none of the icons added by `turtle` are present.
![Screenshot from 2024-06-15 13-24-17](https://github.com/NixOS/nixpkgs/assets/47554072/58361110-7d21-40f0-aead-e0f4f1541485)

### Additional context
Looking at `pkgs/by-name/tu/turtle/package.nix` it does not appear that the `gnome.nautilus-python` package is listed as a dependency, but since `turtle`'s nautilus integration is written in python that package would be required for the integration to work. This may be the reason why the integration isn't working, but I'm not sure, as when I tried using a `nix-shell -p turtle -p gnome.nautilus -p gnome.nautilus-python` it also didn't work. It could also be that something else about my system could be stopping it from working, and if anyone wants extra details, I'll be happy to share.

It might also be that `turtle`'s `install.py` is trying to add the nautilus extension as if it was running on a mutable OS, and is trying to modify system files. Looking at the `install.py` there seams to be a few CLI options about installing to the user's home directory, which implies that by default it tries to install system-wide, which may be the problem. If this is the case, would what the `install.py` code copies into the system need to be named in the `package.nix` file or would a hole systemwide NixOS option in `configuration.nix` need to be set?

I'm new to using NixOS and if I'm doing anything wrong, please explain or point me to the relevant documentation, so I can learn.

The `turtle` package was added in pull request #313605

### Notify maintainers

@aleksanaa
@aleksana

In the `package.nix` the maintainer was listed as `aleksana` (without a second `a`) but that didn't look like the right GitHub user, so I'm pinging both. This may also be a problem to fix.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.1409.cc54fb41d137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319958
