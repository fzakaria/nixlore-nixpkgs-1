From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Sun, 25 Feb 2024 11:19:34 +0000
Message-ID: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This draft PR starts update work for the upcoming GNOME 46 release.

- Schedule: https://wiki.gnome.org/FortySix
- Project: TBD
- Previous major release: #247766
- Tool for reviewing changes: https://github.com/jtojnar/nonemast
- Release announcement: https://release.gnome.org/46/
- Hydra jobset: https://hydra.nixos.org/jobset/nixpkgs/gnome

### How to help

- test running your system from this branch (warning: you might not be able to roll back to 45 without dropping all configuration)
- test running new versions of software from this branch
- check hydra builds
  1. look at the latest evaluation in the [jobset](https://hydra.nixos.org/jobset/nixpkgs/gnome)
  2. check the _newly/still failing jobs_ tab, look for red crosses ❌ 
  3. open the individual failures' logs
  4. if you see any failures that look like dependency issue or anything that could be caused by this PR, report it in a comment, or open a PR against gnome-46 branch, if you are able to.
- report any and all problems!

### Needs work

- [ ] Test and fix darwin stuff
  - [x] [ofborg-eval-nixpkgs-unstable-jobset](https://gist.github.com/GrahamcOfBorg/4371e895f4088a18c02e16ed9ff8c319) fails (gst-plugins-base)
- [ ] g-c-c g-r-d doesn't support password generation: ` WARNING: Failed to open file: Error opening file /usr/share/dict/linux.words: No such file or directory`
  - consider setting `environment.wordlist.enable = true` as part of g-r-d? not enough by itself, would still need to patch
- [x] keyring unlocking doesn't use native prompts all of a sudden?
  - cannot repro
- [x] figure out if there's been any implementation changes that require something on our side for mounting from g-o-a - mounting dav/google accounts?
  - all good
- [x] snapshot crashes on startup/can't open stream
  - https://gitlab.gnome.org/GNOME/snapshot/-/issues/134 maybe this
- [ ] Try the new `gi-compile-repository`, `gi-decompile-typelib` and `gi-inspect-typelib`
  - Decide which output they should belong to (they are in `-bin` right now)
  - Figure out how the gobject-introspection-wrapped wrapper might be used here (?? tbh idk)
- [x] loupe/glycin crashes when loading images
  - seems to be sandboxing/bubblewrap related - we need to fix the sandbox patch, the bind mounts make no sense in the context of nix
  - amaxine: bind mounting /nix/store seems a bit more risky than /usr, but it's unclear to me how to instead pass in the linker and each dep
- [x] write release notes
  - link to official release announcement (see above), mentioning experimental VRR support and GTK renderer changes as notable
  - we no longer ship adwaita-dark by default in 24.05 as it's not supported - remember to update your configuration accordingly (`gnome-themes-extra`, #277944)
  - new g-r-d features as before first require being explicitly enabled in nix (`services.gnome.gnome-remote-desktop.enable`)
- [x] add jxl support where necessary
  - land #299988 and #269563
- [ ] GNOME-adjacent desktop breakages (@bobby285271)
  - [x] cinnamon.cinnamon-control-center: [FTBFS with GOA 3.49](https://github.com/linuxmint/cinnamon-control-center/issues/326) + [gnome-online-accounts-gtk](https://github.com/linuxmint/gnome-online-accounts-gtk)
  - [x] pantheon.elementary-notifications: [FTBFS with Vala 0.56.16](https://github.com/elementary/notifications/issues/222)
  - [x] nixosTests.pantheon: [Requires systemd managed gnome-session](https://github.com/NixOS/nixpkgs/pull/140429)
  - [x] I try to actually do some testing in the following week.
- [x] glib/g-i circular dependency
- [ ] gcr/gnome-keyring ssh-agent changes https://gitlab.gnome.org/GNOME/gnome-build-meta/-/issues/770
  - currently disabling gcr ssh-agent and enabling gnome-keyring ssh-agent
- [x] glycin-loaders doesn't build (see commit)
- [x] all of gstreamer needs updating to 1.24
- [x] fix gjs test failures
  - ~~bobby285271: On 9b23cf84451e85ed15f4182ea5ce8b1f350da58d this runs fine for me~~ See [#gnome:nixos.org](https://matrix.to/#/!XQQVyIbcAcHFvzmcTl:nixos.org/$Xd_m3-iqu98EexX08MlRTfWdXwSXQAUgL3ZRtGvg_9k?via=nixos.org&via=matrix.org&via=tchncs.de)
  - for now just disabling introspection tests
- [x] fix libshumate test failures
  - pending upstream fixes https://gitlab.gnome.org/GNOME/libshumate/-/issues/71
  - amaxine: I'm describing this as done within the context of upstream's acknowledgement
- [x] fix gst-python test failures
  - pending upstream fixes https://gitlab.gnome.org/GNOME/pygobject/-/merge_requests/304
  - hopefully PR fixing will be reviewed so we can confidently add the patch
- [x] fix gnome-remote-desktop/freerdp building
- [x] actually test evolution/evolution-ews (spamassassin tests don't pass so I've not built it)

### Nice to have
- [x] Package Papers (gtk4 port of evince)
  - https://gitlab.gnome.org/GNOME/Incubator/papers
  - https://github.com/NixOS/nixpkgs/pull/299579
- [ ] Ensure all GNOME Circle additions are in nixpkgs
- [x] Extensions
  - https://github.com/NixOS/nixpkgs/pull/302860

### Related
Closes #282102
Closes #300620
Closes #300634
Closes #301052
Closes #299414
Closes #292187

---
GitHub: https://github.com/NixOS/nixpkgs/pull/291339
base-commit: 658d24bf1f3f60abdabd5d7cbe39385d38ac6d7d
