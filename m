From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnupg: cannot use ssh keys in rsync because it unsets DISPLAY before calling ssh breaking gpg tty update
Date: Fri, 23 May 2025 16:42:21 +0000
Message-ID: <410226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410226
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`rysnc` unsets `DISPLAY` (and a few of other environment variables too) before calling `ssh`.  The `/etc/ssh_sshconfig` gpgagent updatestartuptty magic
```
Match host * exec ".../bin/bash -c '.../bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1'"
```
then sets thing so the pinentry program fails. The net result is SSH works fine
```
tyson@tux ~> ssh whitehead.cdnet.ca
Last login: Fri May 23 10:18:39 2025 from 24.54.88.173
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
tyson@whitehead ~> 
```
but rsync is broken
```
tyson@tux ~> rsync whitehead.cdnet.ca:~/Example .
sign_and_send_pubkey: signing failed for RSA "(none)" from agent: agent refused operation
(tyson@whitehead.cdnet.ca) Password: 
```
### Steps to reproduce

Enable gnupg SSH support (I also set the pinentry to `pinentry-qt` to match the KDE default)
```
programs.gnupg.agent = {
  enable = true;
  enableSSHSupport = true;
  pinentryPackage = lib.mkForce pkgs.pinentry-qt;  # this is the default for KDE
};
```
create an use a SSH key
```
ssh-keygen -f example
```
and put the private _example_ part into gpg
```
ssh-add example
```
and the public _example.pub_ into your _~/.ssh/authorized_keys_ file on the remote end.

Now, in an X11 session, you should be able to ssh but not rsync using you new key.

### Expected behaviour

You should be able to use your ssh keys with rsync.

### Screenshots

_No response_

### Relevant log output

The `gpg-agent.service` logs while attempting to rsync
```
tyson@tux ~> journalctl --user -f -u gpg-agent.service
May 23 11:14:39 tux pinentry[2910617]: qt.qpa.xcb: could not connect to display
May 23 11:14:39 tux pinentry[2910617]: qt.qpa.plugin: From 6.5.0, xcb-cursor0 or libxcb-cursor0 is needed to load the Qt xcb platform plugin.
May 23 11:14:39 tux pinentry[2910617]: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
May 23 11:14:39 tux pinentry[2910617]: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
                                       
                                       Available platform plugins are: wayland-egl, wayland, eglfs, linuxfb, minimal, minimalegl, offscreen, vkkhrdisplay, vnc, xcb.
May 23 11:14:39 tux systemd-coredump[2910621]: [🡕] Process 2910617 (.pinentry-qt-wr) of user 1000 terminated abnormally without generating a coredump.
May 23 11:14:39 tux gpg-agent[2906169]: can't connect to the PIN entry module '/nix/store/dgknixv0nar9x9q5w8rzm2bsikwdpz3y-pinentry-qt-1.3.1/bin/pinentry': End of file
May 23 11:14:39 tux gpg-agent[2906169]: ssh sign request failed: No pinentry <GPG Agent>
```
compared to when sshing
```
May 23 10:56:34 tux pinentry[2909198]: qt.gui.icc: fromIccProfile: failed size sanity 2
May 23 10:56:34 tux pinentry[2909198]: qt.gui.icc: fromIccProfile: failed size sanity 2
May 23 10:56:34 tux pinentry[2909198]: qt.gui.icc: fromIccProfile: failed size sanity 2
May 23 10:56:34 tux pinentry[2909198]: Qt: Session management error: None of the authentication protocols specified are supported
```
I think the `xcb-cursor0` stuff is just a red hearing. That is, a warning statement covering the common case of why it fails. I believe the true error is the line above `qt.qpa.xcb: could not connect to display`, and it comes from whatever it is that
```
gpg-connect-agent --quiet updatestartuptty
```
does to the environment the pinentry runs in (I would guess it at least unsets `DISPLAY` there too).

### Additional context

I also created an ssh shim that dumps the environment to a file
```
#!/usr/bin/env bash

env > ssh-shim.envgpg-connect-agent --quiet updatestartuptty
exec ssh "$@"
```
and used that with `rsync`
```
tyson@tux ~> rsync -e ssh-shim whitehead.cdnet.ca:~/Example .
```
to get what environment rsync passes on. It is easy to diff this with the current environment
```
tyson@tux ~> env > ssh.env
tyson@tux ~> diff -U2 ssh.env ssh-shim.env
```
and this does indeed reveal that it is unsetting `DISPLAY` and a few other things.

You can also modify the shim to reset `DISPLAY`
```
#!/usr/bin/env bash

export DISPLAY=:0
exec ssh "$@"
```
and then `rsync` works. And you can unset `DISPLAY` and verify that is sufficient to break `ssh`
```
tyson@tux ~> DISPLAY= ssh whitehead.cdnet.ca
sign_and_send_pubkey: signing failed for RSA "(none)" from agent: agent refused operation
(tyson@whitehead.cdnet.ca) Password: 
```
and log the same messages as you get with `rsync`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.4, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`

### Notify maintainers

Doesn't seem to be a maintainer, so CCing those that the git log shows have touched the startup-tty update magic: @mrcjkb, @SuperSandro2000, @rnhmjoj, @bkchr, @shosti, @fpletz.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410226
